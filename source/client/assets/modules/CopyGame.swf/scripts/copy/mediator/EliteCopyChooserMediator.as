package copy.mediator
{
   import copy.config.CopyConfig;
   import copy.events.EliteCopyEvent;
   import copy.proxy.EliteCopyChooserProxy;
   import copy.proxy.EliteCopyInfoProxy;
   import copy.view.EliteChooseCopyWindow;
   import copy.view.EliteCopyPassModel;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.EliteCopy;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class EliteCopyChooserMediator extends PirateMediator
   {
      
      public static const NAME:String = "EliteCopyChooserMediator";
      
      private var _ui:EliteChooseCopyWindow;
      
      private var proxy:EliteCopyChooserProxy;
      
      private var _passPanel:EliteCopyPassModel;
      
      public function EliteCopyChooserMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as EliteChooseCopyWindow;
         this._ui.showHander = this.showHander;
         this._ui.closeHander = this.closeHandler;
         this.proxy = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
         this._ui.chooseCopyCompnent.addEventListener(EliteCopyEvent.ENTER_ELITE_COPY,this.onClickEnterBtn);
         this._ui.chooseCopyCompnent.addEventListener(EliteCopyEvent.GOLD_PASS,this.onClickGoldPassBtn);
         this._ui.chooseCopyCompnent.addEventListener(EliteCopyEvent.COPY_CLICK,this.onClickCopyBtn);
      }
      
      private function onClickCopyBtn(param1:EliteCopyEvent) : void
      {
         this.proxy.currentEliteCopyID = param1.copyID;
         this.refreshCopyInfo();
         var _loc2_:BabelTimeSocket = BabelTimeSocket.getInstance();
         _loc2_.regCallback(NetConst.RE_ELITECOPY_GETPASSUSERS,this.getPassersCallback);
         _loc2_.sendMessage(NetConst.CS_ELITECOPY_GETPASSUSERS,new SocketCallback(NetConst.RE_ELITECOPY_GETPASSUSERS),this.proxy.currentEliteCopyID);
      }
      
      private function onClickEnterBtn(param1:EliteCopyEvent) : void
      {
         var _loc2_:EliteCopyInfoProxy = facade.retrieveProxy(EliteCopyInfoProxy.NAME) as EliteCopyInfoProxy;
         _loc2_.sendEnterMsg();
      }
      
      private function onClickGoldPassBtn(param1:EliteCopyEvent) : void
      {
         if(this.proxy.attackNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.29"),
               "textFormat":TextFormatLib.red_12px
            });
            return;
         }
         var _loc2_:Number = this.proxy.getGoldPassCost();
         var _loc3_:String = this.proxy.getCurrentEliteCopy().name;
         if(_loc2_)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copy.30"),_loc2_,_loc3_),this.goldPassConfiremOK,null,0,true);
         }
         else
         {
            this.proxy.passByGold();
         }
      }
      
      private function goldPassConfiremOK() : void
      {
         var _loc1_:Number = this.proxy.getGoldPassCost();
         if(MainData.getInstance().userData.gold_num >= _loc1_)
         {
            this.proxy.passByGold();
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.31"),
               "textFormat":TextFormatLib.red_12px
            });
         }
      }
      
      private function showHander(param1:* = null) : void
      {
         viewComponent.visible = false;
         CopyConfig.copyType = CopyConfig.ELITE;
         checkDataAvialable(this.enterCopyChooser);
      }
      
      private function enterCopyChooser() : void
      {
         var _loc1_:BabelTimeSocket = BabelTimeSocket.getInstance();
         _loc1_.regCallback(NetConst.RE_ELITECOPY_GETELITECOPYINFO,this.getEliteCopyInfoCallback);
         _loc1_.sendMessage(NetConst.CS_ELITECOPY_GETELITECOPYINFO,new SocketCallback(NetConst.RE_ELITECOPY_GETELITECOPYINFO));
      }
      
      private function getEliteCopyInfoCallback(param1:SocketDataEvent) : void
      {
         var _loc2_:BabelTimeSocket = BabelTimeSocket.getInstance();
         _loc2_.removeCallback(NetConst.RE_ELITECOPY_GETELITECOPYINFO,this.getEliteCopyInfoCallback);
         this.proxy.setData(param1.data);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var socket:BabelTimeSocket = BabelTimeSocket.getInstance();
         this._ui.chooseCopyCompnent.updateChallengeNum(this.proxy.attackNum,XmlManager.topLimit.elements().(@id == 2)[0].@topLimit);
         this._ui.chooseCopyCompnent.setGroupList(this.proxy.canSeeArr,this.proxy.enterCopyArr,this.proxy.canGoldPassCopy);
         this._ui.chooseCopyCompnent.setGoldPassLabelText(this.proxy.getGoldPassCost().toString());
         this.refreshCopyInfo();
         if(this.proxy.canSeeArr.length)
         {
            socket.regCallback(NetConst.RE_ELITECOPY_GETPASSUSERS,this.getPassersCallback);
            socket.sendMessage(NetConst.CS_ELITECOPY_GETPASSUSERS,new SocketCallback(NetConst.RE_ELITECOPY_GETPASSUSERS),this.proxy.currentEliteCopyID);
         }
         else
         {
            this.showPanel();
         }
      }
      
      private function refreshCopyInfo() : void
      {
         var _loc1_:EliteCopy = this.proxy.getCurrentEliteCopy();
         this._ui.chooseCopyCompnent.updateGroupInfo(_loc1_.awards,_loc1_.items);
      }
      
      private function getPassersCallback(param1:SocketDataEvent) : void
      {
         var _loc2_:BabelTimeSocket = BabelTimeSocket.getInstance();
         _loc2_.removeCallback(NetConst.RE_ELITECOPY_GETPASSUSERS,this.getPassersCallback);
         var _loc3_:Array = param1.data as Array;
         this.showPanel(_loc3_);
      }
      
      private function showPanel(param1:Array = null) : void
      {
         param1 && this._ui.chooseCopyCompnent.updateLatelyPassInfo(param1);
         viewComponent.visible = true;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.ELITE_GOLD_PASS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var notification:INotification = param1;
         CopyConfig.ELITE_ATTACK_NUM_MAX;
         switch(notification.getName())
         {
            case NoticeConst.ELITE_GOLD_PASS:
               this.showPassWin(notification.getBody());
               this._ui.chooseCopyCompnent.updateChallengeNum(this.proxy.attackNum,XmlManager.topLimit.elements().(@id == 2)[0].@topLimit);
         }
      }
      
      private function closeHandler(param1:* = null) : void
      {
         if(this._passPanel)
         {
            this._passPanel.parent && this._passPanel.parent.removeChild(this._passPanel);
         }
      }
      
      private function showPassWin(param1:Object) : void
      {
         if(this._passPanel)
         {
            this._passPanel.parent && this._passPanel.parent.removeChild(this._passPanel);
            this._passPanel = null;
         }
         this._passPanel = new EliteCopyPassModel();
         this._passPanel.setState(EliteCopyPassModel.COPY_OUT);
         EliteChooseCopyWindow(viewComponent).addChild(this._passPanel);
         this._passPanel.setData(param1);
         this._passPanel.x = (700 - 378) / 2;
         this._passPanel.y = (this._passPanel.parent.height - this._passPanel.height) / 2;
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
   }
}

