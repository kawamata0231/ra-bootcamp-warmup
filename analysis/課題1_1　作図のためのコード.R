
#この前に、save_absence_originalとclean_absenceを読み込む

# 作図 ----------------------------------------------------------------------
#dataを使う。
data <- df_school_absence
data


data <- data %>%
  mutate(year = as.character(year))

#図１の作図
fig1 <- data %>% 
  group_by(year)%>%
  summarise(
    n_absence_total = sum(n_absence,na.rm = TRUE)
  )%>%
  mutate(
    n_absence_total_mannin = n_absence_total/10000
  )%>%
  ggplot(aes(x=year,y=n_absence_total_mannin))+
  geom_bar(stat = "identity")+
  labs(title = "不登校生徒数の推移",x="年度",y="不登校生徒数（万人）")+
  theme_classic()

fig1

#図2不登校割合の推移、折れ線グラフ、各年の上に小数第2位で四捨五入した数値を記入
fig2 <- data %>%
  group_by(year)%>%
  summarise(
    n_absence_total = sum(n_absence,na.rm = T),
    n_student_total = sum(n_student,na.rm = T)
  )%>%
  mutate(
    ab_rate_total = (n_absence_total/n_student_total)*100
  )%>%
  ggplot(aes(x=year,y=ab_rate_total,group = 1))+
  geom_line()+
  geom_point()+
  geom_text(aes(label = round(ab_rate_total, 1),vjust = -0.5))+
  scale_y_continuous(limits = c(0, NA))+
  theme_classic()+
  labs(title="不登校割合の推移",x="年度",y="割合（%）")

fig2

#図3合計不登校者数と不登校割合を重ねたグラフ、合計は棒グラフで左軸、推移は折れ線グラフで右軸
#→うまくできなかった。
# da <- data %>%
#   group_by(year)%>%
#   summarise(
#     n_absence_total = sum(n_absence,na.rm = TRUE),
#     n_student_total = sum(n_student,na.rm = T)
#   )%>%
#   mutate(
#     ab_rate_total = (n_absence_total/n_student_total)*100,
#     n_absence_total_mannin = n_absence_total/10000
#   )
# 
# da %>%
#   ggplot(aes(x=year,y=ab_rate_total,group = 1))+
#   geom_line(y=ab_rate_total,group = 1)+
#   geom_point()+
#   geom_text(aes(label = round(ab_rate_total, 1),vjust = -0.5))+
#   scale_y_continuous(limits = c(0, NA))+
#   theme_classic()

#図42022 年度のデータに絞って不登校割合のヒストグラム、平均値に破線を引く
data %>%
  filter(year %in% 2022)%>%
  mutate(absence_rate = absence_rate*100)%>%
  ggplot(aes(x=absence_rate))+
  geom_histogram()+
  labs(title="不登校割合の分布",x="不登校割合（%）",y="",caption = "破線は平均値")+
  geom_vline(xintercept = mean(subset(data,year == 2022)$absence_rate*100),
             color = "cyan", linetype = "dashed", size = 1)

#図52022 年度の不登校率が高い順に都道府県を並べて縦棒グラフ、皆さんが実際に行ったことが
#ある都道府県から一番楽しかった場所を 1 つ選んでピンクに、それ以外をグレーで配色（図5）

#↓ミス
# data %>%
#   filter(year %in% 2022)%>%
#   mutate(
#     absence_rate = absence_rate*100
#   )%>%
#   mutate(
#     prefecture = fct_reorder(prefecture,absence_rate)
#   )%>%
#   ggplot(aes(x=absence_rate,y=prefecture))+
#   geom_bar(stat = "identity")+
#   labs(title="都道府県別不登校割合（都道府県別）",x="不登校割合（%）",y="",caption = "")+
#   theme(axis.text.x  = element_text(angle = 0))

data %>%
  filter(year == 2022) %>%
  mutate(
    absence_rate = absence_rate * 100,
    prefecture = fct_reorder(prefecture, absence_rate, .desc = F),
    highlight = ifelse(prefecture == "北海道", "北海道", "その他") 
  ) %>%
  ggplot(aes(x = absence_rate, y = prefecture, fill = highlight)) +
  geom_bar(stat = "identity") +
  scale_fill_manual(values = c("北海道" = "pink", "その他" = "gray")) +
  labs(
    title = "都道府県別不登校割合（2022年）",
    x = "不登校割合（%）",
    y = ""
  ) +
  theme_classic()
