#レクチャー動画を参考に
df_school_absence_cleaned <- 
  list_df_school_absence_original %>%
  map(\(df){
    
    df %>%
      select(!blank)%>%
      mutate(
        n_absence = as.numeric(n_absence),
        prefecture_index = row_number()
      )
    
  })%>%
  bind_rows(.id = "year") %>%
  relocate(prefecture) %>%
  mutate(year = as.numeric(str_remove(year,"年度")))%>%
  arrange(prefecture_index, year) %>%
  select(!prefecture_index)


df_school_absence <- 
  df_student_num_original %>%
  left_join(df_school_absence_cleaned,by = c("prefecture","year"))

df_school_absence <- 
  df_school_absence %>%
  mutate(absence_rate = n_absence / n_student)

saveRDS(df_school_absence,
        "data/cleaned/df_school_absence.rds")
