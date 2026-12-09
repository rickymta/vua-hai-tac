package user.view.userInfoBox
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import game.xmlParsers.valuableBook.ValuableBookManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class VipPrivilegeWindow extends PopUpWindow
   {
      
      public static const NAME:String = "VipPrivilegeWindow";
      
      private var _rechargeContainer:Sprite;
      
      private var _rechargeProgress:ProgressBar;
      
      private var _progressLabel:Label;
      
      private var _noticeLabel:Label;
      
      private var _rechargeBtn:ImgButton;
      
      private var _lightMc:MovieClip;
      
      private var _vipPrivelegeContainer:Sprite;
      
      private var _vipDescScrollPane:ScrollPane;
      
      private var _vipItemContainer:Sprite;
      
      public function VipPrivilegeWindow()
      {
         super(778,427);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("title_recharge").bitmapData);
         this._rechargeContainer = new Sprite();
         this._rechargeContainer.x = 6;
         pane.addChild(this._rechargeContainer);
         this._vipPrivelegeContainer = new Sprite();
         this._vipPrivelegeContainer.x = 6;
         this._vipPrivelegeContainer.y = 68;
         pane.addChild(this._vipPrivelegeContainer);
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(752,306);
         this._vipPrivelegeContainer.addChild(_loc1_);
         var _loc2_:Array = ["vipPrivilege"];
         var _loc3_:int = 1;
         while(_loc3_ <= 12)
         {
            _loc2_.push("v" + _loc3_);
            _loc3_++;
         }
         var _loc4_:VipPrivilegeItem = new VipPrivilegeItem(_loc2_,true);
         this._vipPrivelegeContainer.addChild(_loc4_);
         this._vipDescScrollPane = new ScrollPane(742,270);
         this._vipDescScrollPane.x = 4;
         this._vipDescScrollPane.y = 30;
         this._vipPrivelegeContainer.addChild(this._vipDescScrollPane);
         this._vipItemContainer = new Sprite();
         this._vipDescScrollPane.addToPane(this._vipItemContainer);
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc6_:XML = null;
         var _loc7_:Array = null;
         var _loc8_:VipPrivilegeItem = null;
         var _loc9_:XML = null;
         var _loc10_:UISkin = null;
         var _loc11_:String = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(752,68);
         this._rechargeContainer.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("vipTitle");
         _loc2_.x = 40;
         _loc2_.y = 10;
         this._rechargeContainer.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("pro_gray2");
         _loc3_.setSize(436,20);
         _loc3_.x = 142;
         _loc3_.y = 18;
         this._rechargeContainer.addChild(_loc3_);
         this._rechargeProgress = new ProgressBar(UIManager.getUISkin("pro_yellow"),null,426);
         this._rechargeProgress.updateProgressByVal(0,0);
         this._rechargeProgress.x = 147;
         this._rechargeProgress.y = 23;
         this._rechargeContainer.addChild(this._rechargeProgress);
         this._progressLabel = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this._progressLabel.x = 320;
         this._progressLabel.y = _loc3_.y + 2;
         this._rechargeContainer.addChild(this._progressLabel);
         this._noticeLabel = new Label("",TextFormatLib.format_0xFFED89_12px);
         this._noticeLabel.x = 340;
         this._noticeLabel.y = 40;
         this._rechargeContainer.addChild(this._noticeLabel);
         this._rechargeBtn = new ImgButton(UIManager.getMultiUISkin("button_recharge"));
         this._rechargeBtn.x = 618;
         this._rechargeBtn.y = 10;
         this._rechargeBtn.setToolTip(Globalization.getString("recharge.3"));
         this._rechargeBtn.addEventListener(MouseEvent.CLICK,this.recharge_Handler);
         this._rechargeContainer.addChild(this._rechargeBtn);
         this._lightMc = AssetManager.getMc("CopyWinConditionMC");
         this._lightMc.x = 330;
         this._lightMc.y = 33;
         this._lightMc.stop();
         this._rechargeContainer.addChild(this._lightMc);
         var _loc4_:XML = XmlManager.vipPrivilegeXml;
         var _loc5_:Number = 0;
         for each(_loc6_ in _loc4_.children())
         {
            _loc7_ = [];
            for each(_loc9_ in _loc6_.attributes())
            {
               _loc11_ = String(_loc9_);
               _loc7_.push(ValuableBookManager.transferStr(_loc11_));
            }
            _loc8_ = new VipPrivilegeItem(_loc7_,false);
            _loc10_ = UIManager.getUISkin("splite_small_hor");
            _loc10_.width = 720;
            _loc8_.y = _loc5_ + 4;
            _loc5_ += 27;
            _loc10_.y = _loc5_;
            this._vipItemContainer.addChild(_loc8_);
            this._vipItemContainer.addChild(_loc10_);
         }
      }
      
      public function setData(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc4_:VIPData = VIPManager.instance.getVIPDataByVIP(param1);
         var _loc5_:VIPData = VIPManager.instance.getVIPDataByVIP(param1 + 1);
         var _loc6_:int = param2 - _loc4_.rechargeValue;
         var _loc7_:int = _loc5_.rechargeValue - _loc4_.rechargeValue;
         var _loc8_:int = _loc5_.rechargeValue - param2;
         if(_loc7_ <= 0)
         {
            this._rechargeProgress.updateProgressByVal(param2,_loc4_.rechargeValue);
            this._progressLabel.text = StringUtil.substitute("{0}/{1}",param2,_loc4_.rechargeValue);
            this._noticeLabel.visible = false;
            this.setLightView(false);
         }
         else
         {
            this._rechargeProgress.updateProgressByVal(_loc6_,_loc7_,true);
            this._progressLabel.text = StringUtil.substitute("{0}/{1}",param2,_loc5_.rechargeValue);
            this._noticeLabel.text = StringUtil.substitute(Globalization.getString("recharge.8"),_loc8_,param1 + 1);
            this.setLightView(param3);
         }
      }
      
      private function setLightView(param1:Boolean) : void
      {
         if(param1)
         {
            this._lightMc.play();
            this._rechargeContainer.addChild(this._lightMc);
         }
         else
         {
            this._lightMc.stop();
            this._lightMc.parent && this._lightMc.parent.removeChild(this._lightMc);
         }
      }
      
      private function recharge_Handler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
      }
      
      override public function get posHeight() : Number
      {
         return 427;
      }
      
      override public function close() : void
      {
         this.setLightView(false);
         super.close();
      }
   }
}

