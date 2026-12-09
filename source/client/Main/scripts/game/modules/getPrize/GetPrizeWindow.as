package game.modules.getPrize
{
   import flash.events.Event;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GetPrizeWindow extends PopUpWindow
   {
      
      private var _getPrizeUI:GetPrizeUI;
      
      public function GetPrizeWindow(param1:int = 359, param2:int = 280)
      {
         super(param1,param2);
         this.isLive = true;
         this.title = Globalization.getString("copyPrize.25");
         this._getPrizeUI = new GetPrizeUI();
         pane.addChild(this._getPrizeUI);
         this.init();
      }
      
      private function init() : void
      {
         this._getPrizeUI.addEventListener(GetPrizeUI.GET_PRIZE,this.getPrizeHandler);
      }
      
      public function setBoxPrizeInfo(param1:Object, param2:int, param3:Boolean) : void
      {
         this._getPrizeUI.setRewardInfo(param1,param2,param3);
      }
      
      private function getPrizeHandler(param1:Event) : void
      {
         this.dispatchEvent(param1);
      }
      
      public function setGetBtn() : void
      {
         this._getPrizeUI.setGetRewardBtn();
      }
   }
}

