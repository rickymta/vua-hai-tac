package game.modules.user.view.soulTransfer
{
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.window.PopUpWindow;
   
   public class ManlyTransfreWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ManlyTransfreWindow";
      
      public var freeManlyTransfre:ManlyListTransfer;
      
      private var heroArr:Array = [];
      
      public function ManlyTransfreWindow()
      {
         super(721,470);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("AdvTitle").bitmapData);
         this.freeManlyTransfre = new ManlyListTransfer();
         var _loc1_:int = int(MainData.getInstance().manlyData.oneManlyHeroArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.heroArr.push(MainData.getInstance().manlyData.oneManlyHeroArr[_loc2_]);
            _loc2_++;
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step60))
         {
            this.heroArr.unshift(0);
         }
         this.freeManlyTransfre.setData(this.heroArr);
         this.freeManlyTransfre.x = 10;
         this.freeManlyTransfre.y = 20;
         this.addChild(this.freeManlyTransfre);
      }
      
      override public function dispose() : void
      {
         CustomToolTipManager.instance.removeTip();
         super.dispose();
      }
   }
}

