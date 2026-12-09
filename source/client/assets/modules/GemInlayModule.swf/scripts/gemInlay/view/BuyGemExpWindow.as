package gemInlay.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import gemInlay.config.GemInlayManager;
   import gemInlay.event.BuyExpEvent;
   import gemInlay.view.mc.BuyExpMC;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class BuyGemExpWindow extends PopUpWindow
   {
      
      public static var winWidth:int = 440;
      
      public static const HEIGHT:int = 242;
      
      public static const NAME:String = "BuyGemExpWindow";
      
      private var _buysMcArr:Array = [];
      
      private var _gemLable:Label;
      
      public function BuyGemExpWindow(param1:int)
      {
         if(param1 == 1)
         {
            winWidth = 168;
         }
         else if(param1 == 2)
         {
            winWidth = 304;
         }
         super(winWidth,HEIGHT);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("buyGemExpTitle").bitmapData);
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc2_.setSize(winWidth - 25,164);
         _loc2_.x = 8;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc3_.setSize(226,30);
         _loc3_.x = winWidth - _loc3_.width >> 1;
         _loc3_.y = 168;
         pane.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("gemExpBall");
         _loc4_.x = _loc3_.x + 60;
         _loc4_.y = 168;
         pane.addChild(_loc4_);
         this._gemLable = new Label("",TextFormatLib.format_verdana_0xFFF600_12px);
         this._gemLable.x = _loc3_.x + 102;
         this._gemLable.y = 172;
         pane.addChild(this._gemLable);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:int = 0;
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:BuyExpMC = null;
         this._gemLable.text = String(MainData.getInstance().userData.gem_exp);
         var _loc1_:int = 0;
         for each(_loc3_ in XmlManager.gemExp.children())
         {
            _loc2_ = int(_loc3_.@id);
            _loc4_ = int(_loc3_.@openVipGrade3);
            _loc5_ = int(MainData.getInstance().userData.vip);
            if(_loc5_ >= _loc4_)
            {
               _loc6_ = new BuyExpMC(GemInlayManager.getBuyExpInfo(_loc2_));
               _loc6_.gradeId = _loc2_;
               _loc6_.x = 36 + _loc1_ * 136;
               _loc6_.y = 10;
               pane.addChild(_loc6_);
               this._buysMcArr.push(_loc6_);
               _loc1_++;
               _loc6_.buyBtn.addEventListener(MouseEvent.CLICK,this.onBuyClickHandler);
            }
         }
      }
      
      private function onBuyClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = BuyExpMC(param1.target.parent).gradeId;
         this.dispatchEvent(new BuyExpEvent(BuyExpEvent.BUY_GEM_EXP,_loc2_));
      }
      
      public function updateExp() : void
      {
         this._gemLable.text = String(MainData.getInstance().userData.gem_exp);
      }
   }
}

