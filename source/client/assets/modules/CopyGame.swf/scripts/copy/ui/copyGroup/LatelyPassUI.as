package copy.ui.copyGroup
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class LatelyPassUI extends UISprite
   {
      
      public var isEmpty:Boolean = true;
      
      public var uid:int;
      
      public var userName:Label;
      
      public var level:Label;
      
      public var camp:Label;
      
      public var bg:UISkin;
      
      private var _clickBg:UISkin;
      
      private var _overBg:UISkin;
      
      public function LatelyPassUI(param1:TextFormat = null)
      {
         super();
         this.buttonMode = true;
         this.mouseChildren = false;
         this.bg = UIManager.getUISkin("text_bg_2");
         this.bg.width = 184;
         this.bg.height = 21;
         this.addChild(this.bg);
         this._clickBg = UIManager.getUISkin("select_mask");
         this._clickBg.width = 174;
         this._clickBg.height = 19;
         this._clickBg.x = 5;
         this._overBg = UIManager.getUISkin("select_mask");
         this._overBg.width = 174;
         this._overBg.height = 19;
         this._overBg.x = 5;
         this.userName = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px,null,true);
         this.userName.defaultTextFormat = param1 || TextFormatLib.format_verdana_0xffed89_12px;
         this.userName.y = 1;
         this.userName.autoSize = "center";
         this.userName.width = 94;
         this.addChild(this.userName);
         this.level = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px,null,true);
         this.level.defaultTextFormat = param1 || TextFormatLib.format_verdana_0xffed89_12px;
         this.level.x = 92;
         this.level.y = 1;
         this.level.autoSize = "center";
         this.level.width = 45;
         this.addChild(this.level);
         this.camp = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px,null,true);
         this.camp.defaultTextFormat = param1 || TextFormatLib.format_verdana_0xffed89_12px;
         this.camp.x = 142;
         this.camp.y = 1;
         this.camp.autoSize = "center";
         this.camp.width = 37;
         this.addChild(this.camp);
         this.addEventListener(MouseEvent.CLICK,this.onMouseHandler);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseHandler);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseHandler);
      }
      
      private function onMouseHandler(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.CLICK:
               break;
            case MouseEvent.MOUSE_OVER:
               this.addChildAt(this._overBg,1);
               break;
            case MouseEvent.MOUSE_OUT:
               this._overBg.parent && this._overBg.parent.removeChild(this._overBg);
         }
      }
   }
}

