package formation.mediator
{
   import formation.commmand.FormationSmithCommand;
   import formation.events.FormationReplaceEvent;
   import formation.events.FormationSmithEvent;
   import formation.proxy.FormationSmithProxy;
   import formation.view.FormationBlackSmithWindow;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.formation.FormationsOwnData;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class FormationBlackSmithMediator extends PirateMediator
   {
      
      public static const NAME:String = "TreasureBlackSmithMediator";
      
      private var _treasureSmithWin:FormationBlackSmithWindow;
      
      public function FormationBlackSmithMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._treasureSmithWin = param1 as FormationBlackSmithWindow;
         this._treasureSmithWin.showHander = this.showHandler;
         this._treasureSmithWin.formationRefreshPanel.addEventListener(FormationSmithEvent.FORMATION_SMITH,this.onTreasureSmithEvent);
         this._treasureSmithWin.formationRefreshPanel.addEventListener(FormationReplaceEvent.FORMATION_SMITH_REPLACE,this.onFormationSmithReplace);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this._treasureSmithWin.formationRefreshPanel.setRefreshData(MainData.getInstance().ownFormationsData);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function onTreasureSmithEvent(param1:FormationSmithEvent) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:Number = 0;
         var _loc2_:FormationsOwnData = MainData.getInstance().ownFormationsData;
         if(_loc2_.openSealNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.15"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc3_:Array = param1.layers;
         if(_loc3_ == null || _loc3_.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc4_:int = param1.smithType;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:Number = Number(MainData.getInstance().userData.belly_num);
         _loc6_ = this.getSmithCost(_loc2_.costBelly,_loc3_);
         var _loc10_:FormationSmithProxy = facade.retrieveProxy(FormationSmithProxy.NAME) as FormationSmithProxy;
         if(_loc4_ == 0)
         {
            _loc5_ = this.getSmithCost(_loc2_.costGold,_loc3_);
            _loc11_ = Number(MainData.getInstance().userData.gold_num);
            if(_loc5_ > _loc11_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.17"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc6_ > _loc9_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.18"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            _loc4_ = 2;
         }
         else if(_loc4_ == 1)
         {
            _loc5_ = this.getSmithCost(_loc2_.costItemsNum,_loc3_);
            _loc8_ = int(MainData.getInstance().bagData.userBag.numItems(_loc2_.costItem));
            if(_loc5_ > _loc8_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("formation.28"),MessageReceive.getItemColorName(_loc2_.costItem)),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(_loc6_ > _loc9_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureSmith.18"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         sendNotification(NoticeConst.CS_FORMATION_SMITH,{
            "smithType":_loc4_,
            "layer":_loc3_
         });
      }
      
      public function getSmithCost(param1:Array, param2:Array) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in param2)
         {
            _loc3_ += int(param1[_loc4_ - 1]);
         }
         return _loc3_;
      }
      
      private function onFormationSmithReplace(param1:FormationReplaceEvent) : void
      {
         sendNotification(NoticeConst.CS_FORMATION_SMITH_REPLACE,{"layer":param1.replaceLayer});
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_FORMATION_SMITH,FormationSmithCommand);
         facade.registerCommand(NoticeConst.CS_FORMATION_SMITH_REPLACE,FormationSmithCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_FORMATION_SMITH);
         facade.removeCommand(NoticeConst.CS_FORMATION_SMITH_REPLACE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:FormationSmithProxy = facade.retrieveProxy(FormationSmithProxy.NAME) as FormationSmithProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_FORMATION_SMITH:
               this._treasureSmithWin.formationRefreshPanel.setRefreshData(MainData.getInstance().ownFormationsData);
               this._treasureSmithWin.formationRefreshPanel.updateRefreshData(param1.getBody() as Array);
               break;
            case NoticeConst.SC_FORMATION_SMITH_REPLACE:
               this._treasureSmithWin.formationRefreshPanel.setRefreshData(MainData.getInstance().ownFormationsData);
               this._treasureSmithWin.formationRefreshPanel.updateReplaceData(param1.getBody() as Array);
               sendNotification(NoticeConst.SC_FORMATION_INCREASELV);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_FORMATION_SMITH_REPLACE,NoticeConst.SC_FORMATION_SMITH];
      }
   }
}

