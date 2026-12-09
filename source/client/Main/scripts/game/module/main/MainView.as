package game.module.main
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.KeyboardManager;
   import game.manager.MouseManager;
   import game.manager.ParaEvent;
   import game.modules.loading.view.LoadingPanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.ui.uiloader.LoadingView;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.utils.FrameCenterAdv;
   
   public class MainView extends UISprite
   {
      
      public var gameView:UISprite;
      
      public var gameViewLow:UISprite;
      
      public var gameViewMiddle:UISprite;
      
      public var gameViewTop:UISprite;
      
      public var uiView:UIView;
      
      public var popContainer:UISprite;
      
      public var topView:UISprite;
      
      public var guideView:UISprite;
      
      private var tmpContainer:Sprite = new Sprite();
      
      public function MainView()
      {
         super();
         Core.mainView = this;
         this.mouseEnabled = false;
         this.init();
         this.gameView = new UISprite();
         addChild(this.gameView);
         this.gameViewLow = new UISprite();
         this.gameViewMiddle = new UISprite();
         this.gameViewTop = new UISprite();
         this.gameViewLow.mouseEnabled = false;
         this.gameViewMiddle.mouseEnabled = false;
         this.gameViewTop.mouseEnabled = false;
         this.gameView.addChild(this.gameViewLow);
         this.gameView.addChild(this.gameViewMiddle);
         this.gameView.addChild(this.gameViewTop);
         this.uiView = new UIView();
         this.uiView.mouseEnabled = false;
         addChild(this.uiView);
         Core.popContainer = this.popContainer = new UISprite();
         addChild(this.popContainer);
         PopUpCenter.init(this.popContainer);
         UISprite.initial(this);
         Core.guideView = this.guideView = new UISprite();
         this.guideView.graphics.beginFill(16777215,0);
         this.guideView.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         this.guideView.graphics.endFill();
         addChild(this.guideView);
         Core.guideView.visible = false;
         Core.topView = this.topView = new UIView();
         this.topView.mouseEnabled = false;
         addChild(this.topView);
         Core.frameAdv = new FrameCenterAdv(Core.frameCenter);
         this.addEventListener(Event.ADDED_TO_STAGE,this.addtostageEvent);
         addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      protected function onKey(param1:ParaEvent) : void
      {
         var _loc2_:Sprite = this.parent as Sprite;
         var _loc3_:int = _loc2_.numChildren;
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_.push(_loc2_.getChildAt(_loc5_));
            _loc5_++;
         }
         var _loc6_:int = this.numChildren;
         var _loc7_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc7_.push(this.getChildAt(_loc5_));
            _loc5_++;
         }
         switch(param1.para)
         {
            case 48:
               this.stage.mouseChildren = true;
               break;
            case 49:
               this.gameViewLow.visible = !this.gameViewLow.visible;
               break;
            case 50:
               this.gameViewMiddle.visible = !this.gameViewMiddle.visible;
               break;
            case 51:
               this.gameViewTop.visible = !this.gameViewTop.visible;
               break;
            case 52:
               this.uiView.visible = !this.uiView.visible;
               break;
            case 53:
               this.popContainer.visible = !this.popContainer.visible;
               break;
            case 54:
               this.topView.visible = !this.topView.visible;
               break;
            case 55:
               this.guideView.visible = !this.guideView.visible;
               break;
            case 56:
               this.gameView.visible = !this.gameView.visible;
               break;
            case 57:
               this.visible = !this.visible;
         }
      }
      
      private function testDraw(param1:Sprite) : void
      {
         param1.x += 50;
      }
      
      public function showGame(param1:int) : void
      {
         switch(param1)
         {
            case 1:
               this.gameView.addChild(this.gameViewLow);
               this.gameViewMiddle.parent && this.gameViewMiddle.parent.removeChild(this.gameViewMiddle);
               this.gameViewTop.parent && this.gameViewTop.parent.removeChild(this.gameViewTop);
               break;
            case 2:
               this.gameViewLow.parent && this.gameViewLow.parent.removeChild(this.gameViewLow);
               this.gameView.addChild(this.gameViewMiddle);
               this.gameViewTop.parent && this.gameViewTop.parent.removeChild(this.gameViewTop);
               break;
            case 3:
               this.gameViewLow.parent && this.gameViewLow.parent.removeChild(this.gameViewLow);
               this.gameViewMiddle.parent && this.gameViewMiddle.parent.removeChild(this.gameViewMiddle);
               this.gameView.addChild(this.gameViewTop);
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
      }
      
      private function addtostageEvent(param1:Event) : void
      {
         this.removeEventListener(Event.REMOVED_FROM_STAGE,this.addtostageEvent);
         this.stage.addEventListener(Event.RESIZE,this.resize);
         Core.loadingView = new LoadingView();
         Core.loadingView.graphics.beginFill(14079702,0.1);
         Core.loadingView.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         Core.loadingView.graphics.endFill();
         Core.loadingView.visible = false;
         Core.loadingView.addChild(LoadingPanel.getInstance());
         addChild(Core.loadingView);
         Core.stg = this.stage;
         KeyboardManager.instance.init(this.stage);
         MouseManager.ins.init(this.stage);
         this.resize(null);
      }
      
      private function resize(param1:Event) : void
      {
         Core.stgW = Core.stg.stageWidth;
         Core.stgH = Core.stg.stageHeight;
         Core.loadingView.graphics.clear();
         Core.loadingView.graphics.beginFill(14079702,0.1);
         Core.loadingView.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         Core.loadingView.graphics.endFill();
         PopUpCenter.reLayout();
         AppFacade.instance.sendNotification(NoticeConst.STAGE_RESIZE);
         this.guideView.graphics.clear();
         this.guideView.graphics.beginFill(16777215,0);
         this.guideView.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         this.guideView.graphics.endFill();
      }
      
      private function init() : void
      {
         AppFacade.instance.registerMediator(new MainViewMediator(MainViewMediator.NAME,this));
      }
      
      private function drawBackGroundColor() : void
      {
         this.graphics.beginFill(11124440);
         this.graphics.drawRect(0,0,1024,600);
         this.graphics.endFill();
      }
   }
}

