package launch.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import game.Environment;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import launch.mediator.LaunchPrizeMediator;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class LaunchPrizeWindow extends PopUpWindow
   {
      
      public static const ITEM_NUM:int = 3;
      
      public static const ITEMID_ARR:Array = [70301,70401,120009];
      
      private var _downLoadBtn:ImgButton;
      
      public var getPrizeBtn:Button;
      
      public function LaunchPrizeWindow()
      {
         super(384,300);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_launch_prize").bitmapData);
         this.init();
         AppFacade.instance.registerMediator(new LaunchPrizeMediator(this));
      }
      
      private function init() : void
      {
         var _loc8_:Slot = null;
         var _loc9_:SlotTemplete = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(372,226);
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("launchTitle");
         _loc2_.x = (372 - _loc2_.width) / 2;
         _loc2_.y = 10;
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("launchPrize.1"),TextFormatLib.format_verdana_0xffed89_12px);
         _loc3_.x = 12;
         _loc3_.y = _loc2_.y + _loc2_.height + 14;
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("launchPrize.2"),TextFormatLib.format_verdana_0xffed89_12px);
         _loc4_.x = 12;
         _loc4_.y = _loc3_.y + _loc3_.height + 22;
         pane.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("descBorder");
         _loc5_.setSize(348,68);
         _loc5_.x = 12;
         _loc5_.y = 145;
         pane.addChild(_loc5_);
         var _loc6_:Sprite = new Sprite();
         _loc6_.x = 90;
         _loc6_.y = 154;
         pane.addChild(_loc6_);
         var _loc7_:int = 0;
         while(_loc7_ < ITEM_NUM)
         {
            _loc8_ = new Slot();
            _loc9_ = new SlotTemplete();
            _loc9_.tempID = ITEMID_ARR[_loc7_];
            _loc8_.setItem(_loc9_);
            _loc8_.x = _loc7_ * 70;
            _loc6_.addChild(_loc8_);
            _loc7_++;
         }
         this.getPrizeBtn = new Button(Globalization.getString("Gl.77"),null,75,UIManager.getMultiUISkin("button_big"));
         this.getPrizeBtn.x = (372 - this.getPrizeBtn.width) / 2;
         this.getPrizeBtn.y = 226;
         pane.addChild(this.getPrizeBtn);
      }
      
      private function onClickDownLoadBtn(param1:MouseEvent) : void
      {
         var _loc2_:String = Environment.loadingParams.clientDownLoad;
         _loc2_ && navigateToURL(new URLRequest(_loc2_));
      }
      
      public function setBtnStatus(param1:Boolean) : void
      {
         if(param1)
         {
            this.getPrizeBtn.filters = [];
            this.getPrizeBtn.mouseEnabled = true;
         }
         else
         {
            this._downLoadBtn = new ImgButton(UIManager.getMultiUISkin("downLoad"));
            this._downLoadBtn.x = 230;
            this._downLoadBtn.y = 100;
            pane.addChild(this._downLoadBtn);
            this._downLoadBtn.addEventListener(MouseEvent.CLICK,this.onClickDownLoadBtn);
            this.getPrizeBtn.filters = [FilterLib.enbaleFilter];
            this.getPrizeBtn.mouseEnabled = false;
         }
      }
      
      override public function close() : void
      {
         super.close();
         AppFacade.instance.removeMediator(LaunchPrizeMediator.NAME);
      }
   }
}

