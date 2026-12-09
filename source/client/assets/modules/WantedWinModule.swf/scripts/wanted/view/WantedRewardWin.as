package wanted.view
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class WantedRewardWin extends PopUpWindow
   {
      
      public static const NAME:String = "WantedRewardWin";
      
      private var compBg:UISkin;
      
      private var prizePane:ScrollPane;
      
      private var rankLb:Label;
      
      private var awardLb:Label;
      
      private var confirmBtn:Button;
      
      public function WantedRewardWin()
      {
         var _loc4_:RankItem = null;
         var _loc5_:int = 0;
         super(405,400);
         setTitleImageData(AssetManager.getImgData("wantedModuleLTit"),-20);
         this.compBg = UIManager.getUISkin("wantedModuleBg");
         this.compBg.width = 390;
         this.compBg.height = 335;
         this.compBg.x = 8;
         this.compBg.y = 30;
         addChild(this.compBg);
         this.rankLb = new Label(Globalization.getString("Gl.146"),TextFormatLib.format_0xebce82_12px);
         this.rankLb.x = this.compBg.x + 45;
         this.rankLb.y = this.compBg.y + 10;
         addChild(this.rankLb);
         this.awardLb = new Label(Globalization.getString("wantedModule.18"),TextFormatLib.format_0xebce82_12px);
         this.awardLb.x = this.compBg.x + 220;
         this.awardLb.y = this.compBg.y + 10;
         addChild(this.awardLb);
         var _loc1_:UISprite = new UISprite();
         this.prizePane = new ScrollPane(390,290);
         this.prizePane.x = 5;
         this.prizePane.y = 70;
         this.prizePane.addToPane(_loc1_);
         addChild(this.prizePane);
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),TextFormatLib.format_0xffb932_12px,70);
         this.confirmBtn.x = 169;
         this.confirmBtn.y = 365;
         addChild(this.confirmBtn);
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmHandler);
         var _loc2_:int = int(XmlManager.wantedRewardXml.children().length());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new RankItem(4,220,118,true);
            _loc5_ = _loc3_ + 1;
            _loc4_.setPrize(_loc5_);
            _loc4_.x = 10;
            _loc4_.y = _loc3_ * 60 + 5;
            _loc1_.addChild(_loc4_);
            _loc3_++;
         }
         this.prizePane.updateUI();
      }
      
      private function confirmHandler(param1:MouseEvent) : void
      {
         this.confirmBtn.removeEventListener(MouseEvent.CLICK,this.confirmHandler);
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function get posHeight() : Number
      {
         return 400;
      }
      
      override public function get posWidth() : Number
      {
         return 405;
      }
   }
}

