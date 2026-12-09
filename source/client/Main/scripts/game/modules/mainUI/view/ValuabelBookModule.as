package game.modules.mainUI.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.effects.FloatBehavior;
   import game.behavior.effects.GlowBehavior;
   import game.manager.UIManager;
   import game.modules.mainUI.mediator.ValuableBookMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.xmlParsers.valuableBook.ValuableBookManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class ValuabelBookModule extends UISprite implements IModulePart
   {
      
      public var bookContainer:Sprite;
      
      private var _bg:UISkin;
      
      private var _img:ImgButton;
      
      private var _title:UISkin;
      
      private var _descTop:Label;
      
      private var _descBottom:Label;
      
      private var _closeBtn:ImgButton;
      
      public var showHandler:Function;
      
      public var hideHandler:Function;
      
      public function ValuabelBookModule()
      {
         super();
         this.bookContainer = new Sprite();
         this.addChild(this.bookContainer);
         this.bookContainer.addEventListener(MouseEvent.ROLL_OVER,this.onOverHandler);
         this.bookContainer.addEventListener(MouseEvent.ROLL_OUT,this.onOverHandler);
         this._bg = UIManager.getUISkin("text_bg_2");
         this._bg.y = 21;
         this._bg.width = 160;
         this._bg.height = 48;
         this.bookContainer.addChild(this._bg);
         this._img = new ImgButton(UIManager.getMultiUISkin("valuabelBook"));
         this._img.x = 100;
         this.bookContainer.addChild(this._img);
         this._title = UIManager.getUISkin("bookTitle");
         this._title.x = 37;
         this._title.y = 4;
         this.bookContainer.addChild(this._title);
         this._descTop = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this._descTop.x = 26;
         this._descTop.y = 30;
         this._descTop.mouseEnabled = false;
         this.bookContainer.addChild(this._descTop);
         this._descBottom = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727],true);
         this._descBottom.x = 26;
         this._descBottom.y = 45;
         this._descBottom.autoSize = "center";
         this._descBottom.width = 84;
         this._descBottom.mouseEnabled = false;
         this.bookContainer.addChild(this._descBottom);
         this._closeBtn = new ImgButton(UIManager.getMultiUISkin("book_close_btn"));
         this._closeBtn.x = 16;
         this._closeBtn.y = 10;
         this._closeBtn.visible = false;
         this.bookContainer.addChild(this._closeBtn);
         this._closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseHander);
         AppFacade.instance.registerMediator(new ValuableBookMediator(this));
         this.addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.buttonMode = true;
      }
      
      private function onOverHandler(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               this._closeBtn.visible = true;
               break;
            case MouseEvent.ROLL_OUT:
               this._closeBtn.visible = false;
         }
      }
      
      private function onCloseHander(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         param1.stopPropagation();
         this.visible = false;
         if(PopUpCenter.containsWin(ModuleName.MODULE_VALUABLE_BOOK))
         {
            _loc2_ = PopUpCenter.getWinByName(ModuleName.MODULE_VALUABLE_BOOK);
            _loc2_.changeCheckBoxWhenCloseMainUi();
         }
      }
      
      private function addToStageHandler(param1:Event) : void
      {
         this.removeEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.x = Core.stgW - this.width - 4;
         this.y = Core.stgH - 240;
      }
      
      public function setDescText(param1:String, param2:String) : void
      {
         this._descTop.text = param1.replace(/\,/g,"  ");
         this._descBottom.htmlText = ValuableBookManager.transferStr(param2);
      }
      
      public function addBtnLight() : void
      {
         BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,this._img,0.5,0,5);
         BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,this._img,{
            "duration":0.5,
            "strength":1.5,
            "color":9561600
         });
      }
      
      public function removeBtnLight() : void
      {
         BehaviorManager.getInstance().removeBehavior(FloatBehavior,this._img);
         BehaviorManager.getInstance().removeBehavior(GlowBehavior,this._img);
      }
      
      public function resizeStage() : void
      {
         this.x = Core.stgW - this.width - 4;
         this.y = Core.stgH - 240;
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
      }
   }
}

