package game.modules.world.view.com
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class TitlePanel extends UISprite
   {
      
      public static const event_clickGotoArea:String = "AreaPage_event_clickGotoArea";
      
      public var btnWorld:ImgButton;
      
      public var btnReturn:ImgButton;
      
      public var btnShip:ImgButton;
      
      public var goButton:ImgButton;
      
      public var btnMail:ImgButton;
      
      private var bg:UISkin;
      
      private var arr:Array = [];
      
      public function TitlePanel(param1:String)
      {
         super();
         this.goButton = new ImgButton(UIManager.getMultiUISkin(param1));
         addChild(this.goButton);
         this.bg = UIManager.getUISkin("green_bottombg");
         addChild(this.bg);
         this.bg.x = this.goButton.width + 45 - 20;
         this.bg.y = 27;
         this.btnWorld = new ImgButton(UIManager.getMultiUISkin("btn_world"));
         addChild(this.btnWorld);
         this.btnReturn = new ImgButton(UIManager.getMultiUISkin("btn_back"));
         addChild(this.btnReturn);
         this.btnShip = new ImgButton(UIManager.getMultiUISkin("btn_myShip"));
         addChild(this.btnShip);
         this.btnMail = new ImgButton(UIManager.getMultiUISkin("btn_mail"));
         addChild(this.btnMail);
         this.btnReturn.addEventListener(MouseEvent.CLICK,this.clickReturn);
         this.btnShip.addEventListener(MouseEvent.CLICK,this.clickShip);
         this.btnWorld.addEventListener(MouseEvent.CLICK,this.clickWorld);
         this.goButton.addEventListener(MouseEvent.CLICK,this.clickGotoArea);
         this.btnMail.addEventListener(MouseEvent.CLICK,this.clickMail);
         this.checkShow();
      }
      
      public function checkShow() : void
      {
         this.arr.push(this.btnWorld);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6) || true)
         {
            addChild(this.btnShip);
            this.arr.push(this.btnShip);
         }
         else
         {
            this.btnShip.parent && this.btnShip.parent.removeChild(this.btnShip);
         }
         this.arr.push(this.btnMail);
         this.arr.push(this.btnReturn);
         var _loc1_:int = 0;
         while(_loc1_ < this.arr.length)
         {
            this.arr[_loc1_].x = _loc1_ * 65 + this.goButton.width + 45;
            _loc1_++;
         }
         this.bg.width = this.arr.length * 65 + 40;
      }
      
      private function clickMail(param1:Event) : void
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_Mail))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Mail,ModuleParams.act_Close));
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Mail));
         }
      }
      
      private function clickGotoArea(param1:Event) : void
      {
         this.dispatchEvent(new Event(event_clickGotoArea));
      }
      
      private function clickReturn(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
      }
      
      private function clickShip(param1:Event) : void
      {
         GameScene.enterScene(GameScene.SAILBOAT);
      }
      
      private function clickWorld(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDMAP);
      }
   }
}

