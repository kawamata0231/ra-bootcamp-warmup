
setwd("~/RA_bootcamp")

#pacman：インストールしていないものはインストールし、インストール済みのものはそのまま呼び出してくれる！
pacman::p_load(tidyverse,readxl,expss)
library(labelled)

# 2データの読み込み ---------------------------------------------------------------

#生徒数を読み込み
df_student_num_raw <-
  read_xlsx("data/raw/assignment1_data/生徒数/生徒数.xlsx")

#不登校生徒数を読み込み
folder_path_absence <- "data/raw/assignment1_data/不登校生徒数/"

file_path_absence <- list.files(folder_path_absence, 
                                full.names = T)

file_name_absence <- 
  list.files(folder_path_absence,full.names = F) %>%
  str_remove("_不登校生徒数.xlsx")

list_df_school_absence_raw <- 
  map(file_path_absence, \(path){
    
    read_xlsx(path)
    
  })%>%
  setNames(file_name_absence)

#生徒数の名前を変更
df_student_num_original <-
  df_student_num_raw %>%
  rename(
    prefecture = "都道府県",
    year = "年度",
    n_student = "生徒数"
  )

#ラベル追加（動画の方法ではできなかったので代替）
df_student_num_original <-
  df_student_num_raw %>%
  rename(
    prefecture = "都道府県",
    year       = "年度",
    n_student  = "生徒数"
  ) 

df_student_num_original


#なぜか動画の通りにならない。
list_df_school_absence_original <- 
  list_df_school_absence_raw %>%
  map(\(df){
    
    df %>%
      rename(
        prefecture = "都道府県",
        n_absence = "不登校生徒数"
      )
    
  })

saveRDS(list_df_school_absence_original,
        "data/original/list_df_school_absence_original.rds")

saveRDS(df_student_num_original,
        "data/original/df_student_num_original.rds")

#tips
#ctrl shift C で選択した行をコメント化
#ctrl shift Rで↓これができる
# あ --------------------------------------------------------------------
# あ -----------------------------------------------------------------
# インデントを修正するときは、箇所を指定して、ctrl I


