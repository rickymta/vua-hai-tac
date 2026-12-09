package obt
{
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class ObtBtnMc extends UISprite
   {
      
      private var _id:int;
      
      private var _btn:ImgButton;
      
      private var _actiNameLabel:Label;
      
      private var _selBg:UISkin;
      
      private var _isSelect:Boolean = false;
      
      public var clickHandler:Function;
      
      public function ObtBtnMc()
      {
         super();
         this._btn = new ImgButton(UIManager.getMultiUISkin("button_prize"));
         this.addChild(this._btn);
         this._actiNameLabel = new Label("",TextFormatLib.format_0xffed89_12px);
         this._actiNameLabel.y = 10;
         this._actiNameLabel.width = this._btn.width;
         this._actiNameLabel.autoSize = "center";
         this._actiNameLabel.mouseEnabled = false;
         this.addChild(this._actiNameLabel);
         this._selBg = UIManager.getUISkin("selected_general");
         this._selBg.setSize(138,42);
         this.addChild(this._selBg);
         this._selBg.visible = false;
         this._btn.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onRollHandler(param1:MouseEvent) : void
      {
         if(this._isSelect)
         {
            return;
         }
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               this._selBg.visible = true;
               break;
            case MouseEvent.ROLL_OUT:
               this._selBg.visible = false;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.clickHandler && this.clickHandler(this._id);
      }
      
      public function setState(param1:int, param2:String, param3:String, param4:Boolean, param5:Boolean = false) : void
      {
         this._id = param1;
         this._btn.enabled = param4;
         if(param5)
         {
            this._actiNameLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
            this._btn.goState(2);
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._btn,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_OUT);
         }
         else
         {
            this._actiNameLabel.defaultTextFormat = TextFormatLib.format_0xffed89_12px;
            this._btn.goState(0);
         }
         this._actiNameLabel.text = param2;
         this.setToolTip(param3);
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set isSelect(param1:Boolean) : void
      {
         this._isSelect = param1;
         this._selBg.visible = this._isSelect;
      }
   }
}

