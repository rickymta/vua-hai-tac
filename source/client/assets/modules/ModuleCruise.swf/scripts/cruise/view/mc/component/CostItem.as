package cruise.view.mc.component
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class CostItem extends Sprite
   {
      
      private var _goldLabel:Label;
      
      public function CostItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc1_.width = 80;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("gold");
         _loc2_.x = 2;
         _loc2_.y = 3;
         addChild(_loc2_);
         this._goldLabel = new Label("",TextFormatLib.format_0xFFF600_12px);
         this._goldLabel.x = 22;
         this._goldLabel.y = 2;
         addChild(this._goldLabel);
      }
      
      public function updateGoldNum(param1:int) : void
      {
         this._goldLabel.text = String(param1);
      }
   }
}

