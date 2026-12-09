package game.modules.pirateArena.view
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class EscPanel extends UISprite
   {
      
      private var _showBtn:ImgButton;
      
      private var _hideBtn:ImgButton;
      
      private var _hbBtn:ImgButton;
      
      private var _posBtn:ImgButton;
      
      private var _escBtn:ImgButton;
      
      private var _posSp:UISprite;
      
      private var _hbSp:UISprite;
      
      public function EscPanel()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._showBtn = new ImgButton(UIManager.getMultiUISkin("btnTrue"));
         this._showBtn.addEventListener(MouseEvent.CLICK,this.onShowClick);
         this._showBtn.visible = false;
         this._showBtn.setToolTip(Globalization.getString("arenas.23"));
         this.addChild(this._showBtn);
         this._hideBtn = new ImgButton(UIManager.getMultiUISkin("btnFalse"));
         this._hideBtn.addEventListener(MouseEvent.CLICK,this.onHideClick);
         this._hideBtn.visible = true;
         this._hideBtn.setToolTip(Globalization.getString("arenas.24"));
         this.addChild(this._hideBtn);
         this._hbSp = new UISprite();
         this._hbBtn = new ImgButton(UIManager.getMultiUISkin("partner"));
         this._hbBtn.addEventListener(MouseEvent.CLICK,this.onHBClick);
         this._hbSp.x = this._hideBtn.x + this._hideBtn.width + 15;
         this._hbSp.y = this._hideBtn.y;
         this._hbSp.addChild(this._hbBtn);
         this.addChild(this._hbSp);
         this._posSp = new UISprite();
         this._posBtn = new ImgButton(UIManager.getMultiUISkin("formation2"));
         this._posBtn.addEventListener(MouseEvent.CLICK,this.onPosClick);
         this._posSp.addChild(this._posBtn);
         this._posSp.x = this._hbSp.x + this._hbSp.width + 15;
         this._posSp.y = this._hideBtn.y;
         this.addChild(this._posSp);
         this._escBtn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this._escBtn.x = this._posSp.x + this._posSp.width + 15;
         this._escBtn.y = this._hideBtn.y;
         this._escBtn.addEventListener(MouseEvent.CLICK,this.onEscClick);
         this.addChild(this._escBtn);
         this.updateBtnState(false);
      }
      
      private function onShowClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HIDEARENAS_CD_PLAYER,true);
         this._showBtn.visible = false;
         this._hideBtn.visible = true;
      }
      
      private function onHideClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HIDEARENAS_CD_PLAYER,false);
         this._showBtn.visible = true;
         this._hideBtn.visible = false;
      }
      
      private function onHBClick(param1:MouseEvent) : void
      {
         if(!PopUpCenter.containsWin(ModuleName.module_role_heroesPannel))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,0,null,true));
         }
      }
      
      private function onPosClick(param1:MouseEvent) : void
      {
         if(!PopUpCenter.containsWin(ModuleName.module_Formation))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Formation,0,null,true));
         }
      }
      
      private function onEscClick(param1:MouseEvent) : void
      {
         var proxy:PirateArenaProxy = null;
         var confirmWin:Function = null;
         var e:MouseEvent = param1;
         confirmWin = function():void
         {
            proxy.escArenas();
            GameScene.closeScene(GameScene.PIRATE_ARENA_BATTLE);
            AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).close();
            AppFacade.instance.sendNotification(NoticeConst.CS_PIRATE_ARENA_STATE,false);
         };
         proxy = AppFacade.instance.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
         if(PirateArenaManager.instance.returnIsOk() && PirateArenaManager.instance.getEndTime() > 0)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("arenas.10"),XmlManager.arena.elements().@punishTime),confirmWin,null,0,true);
         }
         else
         {
            confirmWin();
         }
      }
      
      public function updateBtnState(param1:Boolean) : void
      {
         this._posBtn.enabled = param1;
         this._hbBtn.enabled = param1;
         if(this._posBtn.enabled)
         {
            this._posSp.unSetToolTip();
            this._hbSp.unSetToolTip();
         }
         else
         {
            this._posSp.setToolTip(Globalization.getString("arenas.25"));
            this._hbSp.setToolTip(Globalization.getString("arenas.27"));
         }
      }
   }
}

