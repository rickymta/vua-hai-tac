package gemInlay.view.mc
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BuyExpMC extends UISprite
   {
      
      public static const BG_HEIGHT:int = 86;
      
      private var _gradeId:int;
      
      public var buyBtn:Button;
      
      public function BuyExpMC(param1:Array)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc2_:UISkin = UIManager.getUISkin(param1[0]);
         _loc2_.y = BG_HEIGHT - _loc2_.height >> 1;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("train_bg");
         _loc3_.setSize(45,18);
         _loc3_.x = 32;
         _loc3_.y = 60;
         this.addChild(_loc3_);
         var _loc4_:Label = new Label(String(param1[3]),TextFormatLib.format_0xffb932_12px,null,true);
         _loc4_.autoSize = "center";
         _loc4_.x = _loc3_.x;
         _loc4_.y = _loc3_.y;
         _loc4_.width = 45;
         this.addChild(_loc4_);
         this.buyBtn = new Button(param1[2],null,80,UIManager.getMultiUISkin(param1[1]));
         this.buyBtn.y = _loc3_.y + _loc3_.height + 5;
         this.addChild(this.buyBtn);
         this.buyBtn.setToolTip(StringUtil.substitute(Globalization.getString("gem.28"),param1[4],param1[3]),UISprite.RIGHT_BOTTOM);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc5_.setSize(85,18);
         _loc5_.y = this.buyBtn.y + this.buyBtn.height + 8;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("gold");
         _loc6_.x = 11;
         _loc6_.y = _loc5_.y + 2;
         this.addChild(_loc6_);
         var _loc7_:Label = new Label(String(param1[4]),TextFormatLib.format_0xffb932_12px);
         _loc7_.x = 32;
         _loc7_.y = _loc5_.y;
         this.addChild(_loc7_);
      }
      
      public function get gradeId() : int
      {
         return this._gradeId;
      }
      
      public function set gradeId(param1:int) : void
      {
         this._gradeId = param1;
      }
   }
}

