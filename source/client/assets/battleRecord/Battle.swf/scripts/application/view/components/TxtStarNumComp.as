package application.view.components
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TxtStarNumComp extends UISprite
   {
      
      private var baseStarOrNum:Label;
      
      private var starNumLb:Label;
      
      private var rateStarOrNum:Label;
      
      private var rateNumLb:Label;
      
      private var rewardStarOrNum:Label;
      
      private var rewardNumLb:Label;
      
      public function TxtStarNumComp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.baseStarOrNum = new Label("",TextFormatLib.format_0xffffff_12px);
         addChild(this.baseStarOrNum);
         this.starNumLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.starNumLb.x = this.baseStarOrNum.x + 15;
         this.starNumLb.y = this.baseStarOrNum.y + 16;
         addChild(this.starNumLb);
         var _loc1_:Label = new Label("×",TextFormatLib.format_0x00FF00_12px);
         _loc1_.x = this.baseStarOrNum.x + 65;
         _loc1_.y = this.baseStarOrNum.y + 10;
         addChild(_loc1_);
         this.rateStarOrNum = new Label("",TextFormatLib.cyanBlue_12px);
         this.rateStarOrNum.x = this.baseStarOrNum.x + 85;
         this.rateStarOrNum.y = this.baseStarOrNum.y;
         addChild(this.rateStarOrNum);
         this.rateNumLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.rateNumLb.x = this.rateStarOrNum.x + 15;
         this.rateNumLb.y = this.rateStarOrNum.y + 16;
         addChild(this.rateNumLb);
         var _loc2_:Label = new Label("＝",TextFormatLib.format_0x00FF00_12px);
         _loc2_.x = this.rateStarOrNum.x + 65;
         _loc2_.y = this.baseStarOrNum.y + 10;
         addChild(_loc2_);
         this.rewardStarOrNum = new Label("",TextFormatLib.cyanBlue_12px);
         this.rewardStarOrNum.x = this.rateStarOrNum.x + 100;
         this.rewardStarOrNum.y = this.rateStarOrNum.y;
         addChild(this.rewardStarOrNum);
         this.rewardNumLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.rewardNumLb.x = this.rewardStarOrNum.x + 15;
         this.rewardNumLb.y = this.rewardStarOrNum.y + 16;
         addChild(this.rewardNumLb);
      }
      
      public function setTxtLbValue(param1:String, param2:int, param3:String, param4:Number, param5:String, param6:Number) : void
      {
         this.baseStarOrNum.text = param1;
         this.starNumLb.text = String(param2);
         this.rateStarOrNum.text = param3;
         this.rateNumLb.text = String(param4);
         this.rewardStarOrNum.text = param5;
         this.rewardNumLb.text = String(param6);
      }
   }
}

