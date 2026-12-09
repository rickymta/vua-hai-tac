package game.data.taskactivity
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TaskActivityInfo
   {
      
      private var xml:XML;
      
      public var id:int;
      
      public var gold_cost:int;
      
      public var direct_arrive:int;
      
      public var reward:int;
      
      public var reward_belly:int;
      
      public var reward_experience:int;
      
      public var reward_gold:int;
      
      public var reward_item:Array;
      
      public var type:int;
      
      public function TaskActivityInfo(param1:XML)
      {
         super();
         this.xml = param1;
         this.id = int(this.xml.@id);
         this.gold_cost = int(this.xml.@gold_cost);
         this.direct_arrive = int(this.xml.@direct_arrive);
         this.reward = int(this.xml.@reward);
         this.reward_belly = int(this.xml.@reward_belly);
         this.reward_experience = int(this.xml.@reward_experience);
         this.reward_gold = int(this.xml.@reward_gold);
         this.reward_item = String(this.xml.@reward_item).split("|");
         this.type = int(this.xml.@type);
      }
      
      public static function parseColor(param1:uint) : String
      {
         return "#" + param1.toString(16);
      }
      
      public function getTips() : String
      {
         var _loc1_:String = "";
         switch(this.type)
         {
            case 1:
               _loc1_ = Globalization.getString("taskactivity.15");
               break;
            case 2:
               _loc1_ = Globalization.getString("taskactivity.16");
               break;
            case 3:
               _loc1_ = Globalization.getString("taskactivity.17");
               break;
            case 4:
               _loc1_ = Globalization.getString("taskactivity.18");
               break;
            case 5:
               _loc1_ = Globalization.getString("taskactivity.19");
               break;
            case 6:
               _loc1_ = Globalization.getString("taskactivity.20");
               break;
            case 7:
               _loc1_ = Globalization.getString("taskactivity.21");
               break;
            case 8:
               _loc1_ = Globalization.getString("taskactivity.22");
               break;
            case 9:
               _loc1_ = Globalization.getString("taskactivity.23");
               break;
            case 10:
               _loc1_ = Globalization.getString("taskactivity.24");
               break;
            case 11:
               _loc1_ = Globalization.getString("taskactivity.25");
               break;
            case 12:
               _loc1_ = Globalization.getString("taskactivity.26");
               break;
            case 13:
               _loc1_ = Globalization.getString("taskactivity.27");
               break;
            case 14:
               _loc1_ = Globalization.getString("taskactivity.28");
               break;
            case 15:
               _loc1_ = Globalization.getString("taskactivity.29");
               break;
            default:
               _loc1_ = "Không tìm thấy cấu hình";
         }
         return _loc1_;
      }
      
      public function addReward() : void
      {
         var _loc2_:IBasicInterface = null;
         var _loc3_:String = null;
         var _loc1_:String = "";
         switch(this.reward)
         {
            case 1:
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + this.reward_belly;
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.30"),this.reward_belly);
               break;
            case 2:
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + this.reward_experience;
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.31"),this.reward_experience);
               break;
            case 3:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + this.reward_gold;
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.32"),this.reward_gold);
               break;
            case 4:
               _loc2_ = ItemManager.getInstance().getItemTemplate(this.reward_item[0]);
               _loc3_ = "<font color=\'" + parseColor(ItemQualityInfo.getQualityColor(_loc2_.quality)) + "\'>" + _loc2_.name + "";
               if(this.reward_item[1] == 1)
               {
                  _loc1_ = StringUtil.substitute("{0}</font>",_loc3_);
               }
               else
               {
                  _loc1_ = StringUtil.substitute("{0}×{1}</font>",_loc3_,this.reward_item[1]);
               }
               break;
            default:
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.33"),this.reward_belly);
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("taskactivity.34") + _loc1_,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      public function getReward() : String
      {
         var _loc2_:IBasicInterface = null;
         var _loc3_:String = null;
         var _loc1_:String = "";
         switch(this.reward)
         {
            case 1:
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.35"),this.reward_belly);
               break;
            case 2:
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.36"),this.reward_experience);
               break;
            case 3:
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.37"),this.reward_gold);
               break;
            case 4:
               _loc2_ = ItemManager.getInstance().getItemTemplate(this.reward_item[0]);
               _loc3_ = "<font color=\'" + parseColor(ItemQualityInfo.getQualityColor(_loc2_.quality)) + "\'>" + _loc2_.name + "</font>";
               if(this.reward_item[1] == 1)
               {
                  _loc1_ = StringUtil.substitute("{0}",_loc3_);
               }
               else
               {
                  _loc1_ = StringUtil.substitute("{0}×{1}",_loc3_,this.reward_item[1]);
               }
               break;
            default:
               _loc1_ = StringUtil.substitute(Globalization.getString("taskactivity.35"),this.reward_belly);
         }
         return _loc1_;
      }
   }
}

