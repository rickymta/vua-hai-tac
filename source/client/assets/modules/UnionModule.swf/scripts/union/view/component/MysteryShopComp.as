package union.view.component
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class MysteryShopComp extends UISprite
   {
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      public var viewBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 3;
      
      private var refreshButton:Button;
      
      public var bellyFreeRefreshLb:Label;
      
      public var goldFreeFefreshLb:Label;
      
      private var whiltStarLb:Label;
      
      public function MysteryShopComp()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.scrollPane = new ScrollPane(625,195);
         this.scrollPane.x = 5;
         this.scrollPane.y = 70;
         addChild(this.scrollPane);
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = 20;
         _loc1_.y = 5;
         this.scrollPane.addToPane(_loc1_);
         this.refreshButton = new Button(Globalization.getString("Gl.71"),TextFormatLib.format_0xffb932_12px,90,UIManager.getMultiUISkin("button_big"));
         this.refreshButton.x = 260 + 215;
         this.refreshButton.y = 260 + 15;
         addChild(this.refreshButton);
         this.bellyFreeRefreshLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.bellyFreeRefreshLb.x = 25;
         this.bellyFreeRefreshLb.y = 295;
         addChild(this.bellyFreeRefreshLb);
         this.goldFreeFefreshLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.goldFreeFefreshLb.x = this.bellyFreeRefreshLb.x + 200;
         this.goldFreeFefreshLb.y = this.bellyFreeRefreshLb.y;
         addChild(this.goldFreeFefreshLb);
         this.whiltStarLb = new Label("",TextFormatLib.format_0x00FF00_14px);
         this.whiltStarLb.x = this.bellyFreeRefreshLb.x;
         this.whiltStarLb.y = this.bellyFreeRefreshLb.y - 35;
         addChild(this.whiltStarLb);
         this.whiltStarLb.text = XmlManager.unionShopXml.guild_shop.attribute("secret_ad");
         this.viewBox = new UIBox();
         this.viewBox.x = 0;
         this.viewBox.y = 3;
         this.viewBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         this.viewBox.rowSpace = 5;
         this.viewBox.lineSpace = 0;
         _loc1_.addChild(this.viewBox);
         this.refreshButton.addEventListener(MouseEvent.CLICK,this.refreshHandler);
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REFRESH_MYSTERY_SHOP);
      }
      
      public function removeItem() : void
      {
         if(this.viewBox)
         {
            while(this.viewBox.numChildren)
            {
               this.viewBox.removeChildAt(0);
            }
         }
      }
      
      public function initCompItem(param1:Object) : void
      {
         var _loc2_:UnionShopItem = new UnionShopItem(true);
         if(int(param1.num) == 0)
         {
            _loc2_.buyButton.text = Globalization.getString("unionShop.28");
            _loc2_.mouseEnabled = false;
            _loc2_.buyButton.enabled = false;
         }
         _loc2_.setInfo(param1);
         this.viewBox.addChild(_loc2_);
      }
   }
}

