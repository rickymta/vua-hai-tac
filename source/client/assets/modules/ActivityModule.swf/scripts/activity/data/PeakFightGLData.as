package activity.data
{
   import util.Globalization;
   
   public class PeakFightGLData
   {
      
      private static var _instance:PeakFightGLData;
      
      public static var lv_is_low:String = getGL("PeakFightActivity.9");
      
      public static var is_not_activity:String = getGL("PeakFightActivity.10");
      
      public static var is_not_signTime:String = getGL("PeakFightActivity.11");
      
      public static var is_not_signed:String = getGL("PeakFightActivity.12");
      
      public static var lv_is_low_notSign:String = getGL("PeakFightActivity.13");
      
      public static var not_updateBattleVal:String = getGL("PeakFightActivity.14");
      
      public static var sign_over:String = getGL("PeakFightActivity.15");
      
      public static var sign_fail:String = getGL("PeakFightActivity.16");
      
      public static var apply_special_sign:String = getGL("PeakFightActivity.17");
      
      public static var apply_normal_sign:String = getGL("PeakFightActivity.18");
      
      public static var sign_txt:String = getGL("PeakFightActivity.3");
      
      public static var cancle_txt:String = getGL("Globalization.38");
      
      public static var sign_counter_time:String = getGL("PeakFightActivity.19");
      
      public static var sign_update_val:String = getGL("PeakFightActivity.20");
      
      public static var sign_use:String = getGL("PeakFightActivity.21");
      
      public static var sign_ok:String = getGL("PeakFightActivity.22");
      
      public static var btn_update_battle_info:String = getGL("PeakFightActivity.23");
      
      public static var tip_rest_sign_num:String = getGL("PeakFightActivity.24");
      
      public static var not_sign_personOver:String = getGL("PeakFightActivity.25");
      
      public static var battle_update_ok:String = getGL("PeakFightActivity.26");
      
      public static var battle_update_fail:String = getGL("PeakFightActivity.27");
      
      public static var sign_special_ok:String = getGL("PeakFightActivity.28");
      
      public static var sign_normal_ok:String = getGL("PeakFightActivity.29");
      
      public static var select_info:String = getGL("PeakFightActivity.30");
      
      public static var click_hallOfMc_fail:String = getGL("PeakFightActivity.31");
      
      public static var sign_fail_again:String = getGL("PeakFightActivity.32");
      
      public function PeakFightGLData()
      {
         super();
      }
      
      private static function getGL(param1:String) : String
      {
         return Globalization.getString(param1);
      }
   }
}

