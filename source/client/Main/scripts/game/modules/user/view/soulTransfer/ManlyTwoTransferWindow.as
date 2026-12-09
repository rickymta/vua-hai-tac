package game.modules.user.view.soulTransfer
{
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.window.PopUpWindow;
   
   public class ManlyTwoTransferWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ManlyTwoTransferWindow";
      
      public var manlyCompUI:ManlyTwoTransferCompUI;
      
      private var heroArr:Array = [];
      
      public function ManlyTwoTransferWindow()
      {
         super(721,470);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("xiuluoManly").bitmapData,-20);
         this.manlyCompUI = new ManlyTwoTransferCompUI();
         var _loc1_:int = int(MainData.getInstance().manlyData.twoManlyHeroArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.heroArr.push(_loc2_);
            _loc2_++;
         }
         this.manlyCompUI.setData(this.heroArr);
         this.manlyCompUI.x = 10;
         this.manlyCompUI.y = 20;
         this.addChild(this.manlyCompUI);
      }
      
      override public function dispose() : void
      {
         CustomToolTipManager.instance.removeTip();
         super.dispose();
      }
   }
}

