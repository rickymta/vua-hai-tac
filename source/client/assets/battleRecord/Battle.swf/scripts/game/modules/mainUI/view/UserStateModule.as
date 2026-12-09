package game.modules.mainUI.view
{
   import com.greensock.TweenMax;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.mainUI.mediator.UserStateModuleMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class UserStateModule extends UISprite implements IModulePart
   {
      
      public static const MAXROW:uint = 6;
      
      private var content:List;
      
      public var bg:UISkin;
      
      public var bgSp:Sprite;
      
      public var scrollbg:UISkin;
      
      public var container:UISprite;
      
      public var scrollPane:ScrollPane;
      
      public var stateTitle:Label;
      
      private var btn_hide:Button;
      
      private var btn_open:Button;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public function UserStateModule()
      {
         super();
         this.y = 140;
         this.bgSp = new Sprite();
         addChild(this.bgSp);
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(new BitmapData(1,1,true,855638016));
         _loc1_.graphics.drawRoundRect(0,0,190,230,10,10);
         _loc1_.graphics.endFill();
         this.bg = new UISkin(new BitmapData(_loc1_.width,_loc1_.height,true,0));
         this.bg.bitmapData.draw(_loc1_);
         this.bgSp.addChild(this.bg);
         this.stateTitle = new Label("",TextFormatLib.white_12px);
         this.stateTitle.x = 30;
         this.stateTitle.y = 3;
         this.bgSp.addChild(this.stateTitle);
         this.scrollPane = new ScrollPane(190,204);
         this.scrollPane.y = 26;
         addChild(this.scrollPane);
         this.scrollbg = new UISkin(new BitmapData(_loc1_.width,_loc1_.height,true,0));
         this.scrollbg.bitmapData.draw(_loc1_);
         this.scrollbg.alpha = 0;
         this.scrollPane.addToPaneAt(this.scrollbg,0);
         this.container = new UISprite();
         this.container.y = -2;
         this.scrollPane.addToPane(this.container);
         this.btn_hide = new Button("",null,26,UIManager.getMultiUISkin("btn_packUp"));
         this.btn_hide.buttonMode = true;
         addChild(this.btn_hide);
         this.btn_open = new Button("",null,26,UIManager.getMultiUISkin("btn_openUp"));
         this.btn_open.buttonMode = true;
         this.btn_open.visible = false;
         addChild(this.btn_open);
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOut);
         addEventListener(MouseEvent.ROLL_OVER,this.rollOver);
         this.rollOut(null);
         AppFacade.instance.registerMediator(new UserStateModuleMediator(this));
      }
      
      private function rollOut(param1:Event) : void
      {
         this.bg.visible = false;
         this.scrollPane.alwaysHideScrollBar = true;
         this.scrollPane.alwaysHideScrollBar = true;
      }
      
      private function rollOver(param1:Event) : void
      {
         this.scrollPane.alwaysHideScrollBar = false;
         this.bg.visible = true;
      }
      
      private function hidePanel_Handler(param1:MouseEvent) : void
      {
         this.btn_hide.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.scrollPane,this.bgSp],0.2,{
            "x":-200,
            "onComplete":this.tweenHidePanel
         });
      }
      
      private function showPanel_Handler(param1:MouseEvent) : void
      {
         this.btn_open.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.scrollPane,this.bgSp],0.2,{
            "x":0,
            "onComplete":this.tweenShowPanel
         });
      }
      
      private function tweenHidePanel() : void
      {
         this.btn_hide.visible = false;
         this.btn_open.visible = true;
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
      }
      
      private function tweenShowPanel() : void
      {
         this.btn_open.visible = false;
         this.btn_hide.visible = true;
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(UserStateModuleMediator.NAME);
      }
   }
}

