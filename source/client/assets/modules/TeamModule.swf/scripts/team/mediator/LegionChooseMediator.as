package team.mediator
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import org.puremvc.as3.interfaces.INotification;
   import team.events.CopyLegionEvent;
   import team.proxy.AbstractTeamChooserProxy;
   import team.proxy.NormalTeamChooserProxy;
   import team.ui.CopyLegionChooseWindow;
   import util.Globalization;
   
   public class LegionChooseMediator extends AbstractTeamChooserMediator
   {
      
      public static const NAME:String = "LegionChooseMediator";
      
      private var _vc:CopyLegionChooseWindow = null;
      
      private var lastArr:Array;
      
      public function LegionChooseMediator(param1:CopyLegionChooseWindow)
      {
         super(NAME,param1);
         this._vc = param1;
      }
      
      override protected function showHandler(param1:Object) : void
      {
         super.showHandler(param1);
         var _loc2_:NormalTeamChooserProxy = facade.retrieveProxy(NormalTeamChooserProxy.NAME) as NormalTeamChooserProxy;
         _loc2_.lastOpenPage = param1.hasOwnProperty("goLastOpenPage") ? _loc2_.lastOpenPage : 1;
         checkDataAvialable(this.onChecked);
      }
      
      private function onChecked() : void
      {
         sendNotification(NoticeConst.CS_LCGET_ENEMIES_DEFEATNUM,{"autoJoinTeamId":this.autoJoinTeamId});
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this._vc = null;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_COPY_RESPONSE_ENEMIES_DEFEAT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:NormalTeamChooserProxy = facade.retrieveProxy(NormalTeamChooserProxy.NAME) as NormalTeamChooserProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_COPY_RESPONSE_ENEMIES_DEFEAT:
               this.setContent(_loc2_.lastOpenPage);
               teamChooserWindow.visible = true;
         }
      }
      
      override protected function setContent(param1:uint) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:CopyTeam = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         super.setContent(param1);
         var _loc2_:NormalTeamChooserProxy = facade.retrieveProxy(NormalTeamChooserProxy.NAME) as NormalTeamChooserProxy;
         _loc2_.lastOpenPage = param1;
         this._vc.setPageNavPageCount(_loc2_.canOpenAttackCopyArmyIds.length);
         this._vc.setCopyList(_loc2_.canOpenAttackCopyArmyIds,param1);
         this.lastArr = [];
         var _loc3_:int = int(_loc2_.canOpenAttackCopyArmyIds.length);
         var _loc4_:int = 0;
         while(_loc4_ < 2 && _loc4_ < _loc3_)
         {
            this.lastArr.push(CopyManager.getCopyTeamByAttackKeyArmyIdAndNumLimitType(_loc2_.canOpenAttackCopyArmyIds[_loc4_],1).id);
            _loc4_++;
         }
         if(this.autoJoinRoomId != 0)
         {
            _loc5_ = false;
            _loc7_ = int(_loc2_.canOpenAttackCopyArmyIds.length);
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               _loc6_ = CopyManager.getCopyTeamByAttackKeyArmyIdAndNumLimitType(_loc2_.canOpenAttackCopyArmyIds[_loc8_],1);
               if(_loc6_.id == this.autoJoinRoomId)
               {
                  _loc5_ = true;
                  break;
               }
               _loc8_++;
            }
            if(!_loc5_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.80")});
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CopyLegionChoose,ModuleParams.act_Close));
               MainData.getInstance().userData.autoJoinTeamLock = false;
               return;
            }
            sendNotification(NoticeConst.ENTER_TEAM_ROOM,{
               "roomID":autoJoinRoomId,
               "proxy":_loc2_,
               "lastFlag":this.lastArr.indexOf(autoJoinRoomId) != -1,
               "autoJoinTeamId":autoJoinTeamId
            });
         }
      }
      
      override protected function onEnterRoom(param1:CopyLegionEvent) : void
      {
         sendNotification(NoticeConst.ENTER_TEAM_ROOM,{
            "roomID":param1.roomId,
            "proxy":this.proxy,
            "lastFlag":this.lastArr.indexOf(param1.roomId) != -1
         });
      }
      
      override public function get proxy() : AbstractTeamChooserProxy
      {
         return facade.retrieveProxy(NormalTeamChooserProxy.NAME) as AbstractTeamChooserProxy;
      }
   }
}

