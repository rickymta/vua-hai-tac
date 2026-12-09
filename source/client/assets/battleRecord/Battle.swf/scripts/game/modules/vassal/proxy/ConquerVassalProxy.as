package game.modules.vassal.proxy
{
   import game.Environment;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.modules.world.view.tips.MobilityTipsWindow;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.CaptainRoom;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.Guid;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ConquerVassalProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.vassal.commands.ConquerVassalProxy";
      
      public function ConquerVassalProxy()
      {
         super(NAME,data);
      }
      
      public function getUserExecution() : int
      {
         return MainData.getInstance().userData.cur_execution;
      }
      
      public function getCurFormationHeroes() : Array
      {
         var _loc1_:int = MainData.getInstance().userData.cur_formation;
         return MainData.getInstance().ownFormationsData.getFormationDataByID(_loc1_).heroList;
      }
      
      public function formationHeroHasEnoughBlood() : Boolean
      {
         var _loc3_:HeroDetailData = null;
         var _loc1_:Array = this.getCurFormationHeroes();
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc1_[_loc2_]);
            if(Boolean(_loc3_) && _loc3_.curHp < _loc3_.maxHp)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function formationHeroHasEnoughBloodPackage() : Boolean
      {
         var _loc2_:int = 0;
         var _loc4_:HeroDetailData = null;
         var _loc1_:Array = this.getCurFormationHeroes();
         var _loc3_:uint = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc1_[_loc3_]);
            if((Boolean(_loc4_)) && _loc4_.curHp < _loc4_.maxHp)
            {
               _loc2_ += _loc4_.maxHp - _loc4_.curHp;
            }
            _loc3_++;
         }
         if(MainData.getInstance().userData.blood_package < _loc2_)
         {
            return false;
         }
         return true;
      }
      
      public function formationHasHero() : Boolean
      {
         return MainData.getInstance().ownFormationsData.curFormationHasHero();
      }
      
      public function conquer(param1:int) : void
      {
         var _loc2_:Boolean = Boolean(MainData.getInstance().userData.vassal_execution);
         if(!this.formationHasHero())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("vassal.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!_loc2_ && this.getUserExecution() < Environment.conquerNeedMovement)
         {
            PopUpCenter.addPopUp(Guid.getUID(),new MobilityTipsWindow(),true,true);
            return;
         }
         if(MainData.getInstance().userData.fight_cdtime * 1000 > TimeManager.getInstance().getTime())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("vassal.7"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_VASSAL_CONQUER,this.conquerHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_VASSAL_CONQUER,new SocketCallback(NetConst.RE_VASSAL_CONQUER),param1);
      }
      
      private function conquerHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:CaptainRoom = null;
         var _loc5_:int = 0;
         if(param1.data.ret == "ok")
         {
            _loc2_ = MainData.getInstance().userData.vassal_execution;
            MainData.getInstance().userData.blood_package = param1.data.atk.bloodPackage;
            _loc3_ = param1.data.add_vassal;
            _loc4_ = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.CAPTAIN_ROOM) as CaptainRoom;
            MainData.getInstance().exitTipsData.vassalCount = MainData.getInstance().exitTipsData.vassalCount + (_loc4_.train_num_per_vassal() - _loc3_.train_num);
            _loc5_ = int(param1.data.del_mst);
            if(_loc2_ > 0)
            {
               --MainData.getInstance().userData.vassal_execution;
            }
            else
            {
               MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution - param1.data.costExecution;
            }
            this.sendNotification(NoticeConst.ENTER_BATTLE,param1.data.atk.fightRet);
         }
         else if(param1.data.ret == "hp_err")
         {
            sendNotification(NoticeConst.BLOOD_OVER);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("vassal.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "is_vassal")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("vassal.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "max_vassal")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("vassal.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "port_err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("vassal.9"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "lock")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("vassal.10"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

