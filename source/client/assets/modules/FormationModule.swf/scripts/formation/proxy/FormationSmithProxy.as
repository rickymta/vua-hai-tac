package formation.proxy
{
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.formation.FormationsOwnData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class FormationSmithProxy extends Proxy
   {
      
      public static const NAME:String = "formation.proxy.FormationSmithProxy";
      
      public var freeNum:int;
      
      public function FormationSmithProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function handNotice(param1:String, param2:Object) : void
      {
         switch(param1)
         {
            case NoticeConst.CS_FORMATION_SMITH:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORMATION_SMITH,this.formationSmithHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORMATION_SMITH,new SocketCallback(NetConst.RE_FORMATION_SMITH,[param2.layer,param2.smithType]),param2.smithType,param2.layer);
               break;
            case NoticeConst.CS_FORMATION_SMITH_REPLACE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORMATION_SMITH_REPLACE,this.formationSmithReplaceHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORMATION_SMITH_REPLACE,new SocketCallback(NetConst.RE_FORMATION_SMITH_REPLACE,[param2.layer]),param2.layer);
               break;
            case NoticeConst.CS_FORMATION_ADVFORMATION:
               this.upStepFormation(int(param2));
         }
      }
      
      private function formationSmithHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:FormationsOwnData = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc7_:* = undefined;
         var _loc8_:Object = null;
         var _loc9_:* = undefined;
         var _loc10_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORMATION_SMITH,this.formationSmithHandler);
         if(param1.data != false)
         {
            _loc2_ = param1.callbackParames[0];
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = MainData.getInstance().ownFormationsData;
            _loc5_ = param1.data.attr.add;
            for(_loc7_ in _loc2_)
            {
               _loc6_ = int(_loc2_[_loc7_]);
               _loc4_.seal_add[_loc6_] = _loc5_[_loc6_];
               if(_loc3_ == 2)
               {
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(_loc4_.costGold[_loc6_ - 1]);
               }
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - int(_loc4_.costBelly[_loc6_ - 1]);
            }
            _loc8_ = param1.data.bag;
            for(_loc9_ in _loc8_)
            {
               _loc10_ = ItemFactory.creatItem(_loc8_[_loc9_]);
               MainData.getInstance().bagData.setGridItem(_loc9_,_loc10_);
            }
            sendNotification(NoticeConst.SC_FORMATION_SMITH,_loc2_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.22"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function formationSmithReplaceHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:FormationsOwnData = null;
         var _loc3_:Array = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORMATION_SMITH_REPLACE,this.formationSmithReplaceHandler);
         if(param1.data != "err")
         {
            _loc2_ = MainData.getInstance().ownFormationsData;
            _loc3_ = param1.callbackParames[0];
            _loc2_.seal_add = param1.data.add;
            _loc2_.freshAllSealInfo(param1.data.now);
            sendNotification(NoticeConst.SC_FORMATION_SMITH_REPLACE,_loc3_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function upStepFormation(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_FORMATION_ADVFORMATION,this.upStepFormationHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORMATION_ADVFORMATION,new SocketCallback(NetConst.CS_FORMATION_ADVFORMATION,[param1]),param1);
      }
      
      private function upStepFormationHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:FormationData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_FORMATION_ADVFORMATION,this.upStepFormationHandler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_);
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc3_.stepCostExperience[_loc3_.step];
            _loc3_.step += 1;
            _loc4_ = int(MainData.getInstance().ownFormationsData.openWakeNum);
            _loc5_ = int(MainData.getInstance().ownFormationsData.openSealNum);
            MainData.getInstance().ownFormationsData.freshOpenSealNum();
            MainData.getInstance().ownFormationsData.freshWakeNum();
            for(_loc6_ in param1.data)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc6_),ItemFactory.creatItem(param1.data[_loc6_]));
            }
            _loc7_ = _loc4_ != MainData.getInstance().ownFormationsData.openWakeNum;
            _loc8_ = _loc5_ != MainData.getInstance().ownFormationsData.openSealNum;
            if(_loc7_ || _loc2_ == MainData.getInstance().userData.cur_formation)
            {
               sendNotification(NoticeConst.FORMATION_FRESH_FIGHT);
            }
            sendNotification(NoticeConst.SC_FORMATION_ADVFORMATION,[_loc2_,_loc8_]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORMATION_SMITH,this.formationSmithHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORMATION_SMITH_REPLACE,this.formationSmithReplaceHandler);
      }
   }
}

