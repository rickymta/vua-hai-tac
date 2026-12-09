package WeekCardModule.views
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class GoldLabel extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _goldLabel:Label;
      
      public function GoldLabel()
      {
         super();
         this.initialize();
      }
      
      private function initialize() : void
      {
         this._bg = UIManager.getUISkin("andi");
         var _loc1_:UISkin = UIManager.getUISkin("gold");
         addChild(_loc1_);
         this._goldLabel = new Label("300",TextFormatLib.format_0xecff1e_12px,[FilterLib.glow_0x272727]);
         this._goldLabel.x = _loc1_.width;
         this._goldLabel.y = -2;
         addChild(this._goldLabel);
      }
      
      public function set text(param1:String) : void
      {
         this._goldLabel.text = param1;
      }
   }
}

