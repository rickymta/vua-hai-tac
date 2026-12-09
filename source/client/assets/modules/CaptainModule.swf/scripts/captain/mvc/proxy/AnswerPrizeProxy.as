package captain.mvc.proxy
{
   import game.data.MainData;
   import game.rooms.IQuestionInterface;
   import game.rooms.PrizeType;
   import game.rooms.QuestionManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.CaptainRoom;
   import game.rooms.framework.templates.Template_CaptainRoom;
   import game.xmlParsers.user.VIPManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class AnswerPrizeProxy extends Proxy
   {
      
      public static const NAME:String = "captain.mvc.proxy.AnswerPrizeProxy";
      
      public function AnswerPrizeProxy()
      {
         super(NAME);
      }
      
      public function answerGetPrize(param1:int, param2:int) : void
      {
         var _loc8_:Template_CaptainRoom = null;
         var _loc3_:IQuestionInterface = QuestionManager.instance.getQuestionByQuestionID(param1);
         var _loc4_:int = int(_loc3_.getPrizeType(param2));
         var _loc5_:Boolean = Boolean(_loc3_.aboutLv(param2));
         var _loc6_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc7_:int = int(_loc3_.getPrizeBaseValue(param2));
         _loc7_ = _loc5_ ? int(_loc6_ * _loc7_) : _loc7_;
         switch(_loc4_)
         {
            case PrizeType.BEELY:
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc7_;
               break;
            case PrizeType.GOLD:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc7_;
               break;
            case PrizeType.SAILNUM:
               _loc8_ = Template_CaptainRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.CAPTAIN_ROOM).templete);
               MainData.getInstance().captainData.sail_times = MainData.getInstance().captainData.sail_times + _loc7_;
               break;
            case PrizeType.FATIGUE:
               MainData.getInstance().captainData.fatigue = MainData.getInstance().captainData.fatigue - _loc7_;
               break;
            case PrizeType.PRODUCE:
               break;
            case PrizeType.EXPERIENCE:
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc7_;
               break;
            case PrizeType.BLOOD_PACKAGE:
               MainData.getInstance().userData.blood_package = MainData.getInstance().userData.blood_package + _loc7_;
         }
      }
      
      public function getQuestiongPrizeInfos(param1:int) : Array
      {
         var _loc5_:Array = null;
         var _loc2_:Array = [];
         var _loc3_:IQuestionInterface = QuestionManager.instance.getQuestionByQuestionID(param1);
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.questionNum)
         {
            _loc5_ = this.getPrizeInfoByAnswer(param1,_loc4_ + 1);
            _loc2_.push(_loc5_[0] == "" ? "" : "[" + _loc5_[0] + "  " + _loc5_[1] + "]");
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getPrizeInfoByAnswer(param1:int, param2:int, param3:Boolean = false) : Array
      {
         var _loc4_:IQuestionInterface = QuestionManager.instance.getQuestionByQuestionID(param1);
         var _loc5_:int = int(_loc4_.getPrizeType(param2));
         var _loc6_:Boolean = Boolean(_loc4_.aboutLv(param2));
         var _loc7_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc8_:int = int(_loc4_.getPrizeBaseValue(param2));
         _loc8_ = _loc6_ ? int(_loc7_ * _loc8_) : _loc8_;
         var _loc9_:String = this.getInfoByType(_loc5_,_loc8_,param3);
         return [_loc9_,_loc8_,_loc5_];
      }
      
      private function getInfoByType(param1:int, param2:int, param3:Boolean) : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = "";
         switch(param1)
         {
            case PrizeType.BEELY:
               _loc4_ = Globalization.beili;
               param3 && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param2);
               break;
            case PrizeType.GOLD:
               _loc4_ = Globalization.jinbi;
               param3 && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + param2);
               break;
            case PrizeType.SAILNUM:
               _loc4_ = Globalization.getString("sail.20");
               if(param3)
               {
                  _loc5_ = int(CaptainRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.CAPTAIN_ROOM)).maxSailNum);
                  if(_loc5_ < MainData.getInstance().captainData.sail_times + param2)
                  {
                     MainData.getInstance().captainData.sail_times = _loc5_;
                  }
                  else
                  {
                     MainData.getInstance().captainData.sail_times = MainData.getInstance().captainData.sail_times + param2;
                  }
               }
               break;
            case PrizeType.FATIGUE:
               _loc4_ = Globalization.getString("sail.51");
               param3 && (MainData.getInstance().captainData.fatigue = MainData.getInstance().captainData.fatigue - param2);
               break;
            case PrizeType.PRODUCE:
               _loc4_ = Globalization.getString("sail.55");
               if(param3 && Boolean(MainData.getInstance().kitchenData.available))
               {
                  if(MainData.getInstance().kitchenData.cook_times < param2)
                  {
                     MainData.getInstance().kitchenData.cook_times = 0;
                  }
                  else
                  {
                     MainData.getInstance().kitchenData.cook_times = MainData.getInstance().kitchenData.cook_times - param2;
                  }
               }
               break;
            case PrizeType.EXPERIENCE:
               _loc4_ = Globalization.yueli;
               param3 && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + param2);
               break;
            case PrizeType.PRESTIGE:
               _loc4_ = Globalization.shengwang;
               param3 && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param2);
               break;
            case PrizeType.BLOOD_PACKAGE:
               _loc4_ = Globalization.getString("sail.52");
               param3 && (MainData.getInstance().userData.blood_package = MainData.getInstance().userData.blood_package + param2);
         }
         return _loc4_;
      }
      
      public function canShowPrize() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().userData.vip);
         return Boolean(VIPManager.instance.getVIPDataByVIP(_loc1_).isShowQuestionPrize());
      }
   }
}

