package cruise.view.mc.component
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class ShowResouceItem extends Sprite
   {
      
      private var _numLabel:Label;
      
      public function ShowResouceItem(param1:String)
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_14");
         _loc2_.setSize(188,40);
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin(param1);
         _loc3_.x = -8;
         _loc3_.y = -4;
         this.addChild(_loc3_);
         this._numLabel = new Label("",TextFormatLib.format_0xFFF000_26px);
         this._numLabel.x = 50;
         this._numLabel.y = 1;
         this.addChild(this._numLabel);
      }
      
      public function updateNum(param1:int) : void
      {
         this._numLabel.text = String(param1);
      }
   }
}

