package consumptiontotalmodule.mvc.view.components
{
   import consumptiontotalmodule.mvc.view.utils.GL;
   import consumptiontotalmodule.mvc.view.utils.TextureName;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class InfoComp extends UISprite
   {
      
      private var _goldAccumTXT:Label;
      
      private var _goldCoinTXT:Label;
      
      private var _gradeBar:UISkin;
      
      private var _gradeMask:UISkin;
      
      private var _gradeW:Number;
      
      private var _infoDate:Label;
      
      public function InfoComp()
      {
         super();
         this._init();
      }
      
      private function _init() : void
      {
         x = 8;
         y = 26;
         addChild(UIManager.getUISkin(TextureName.INFO_BG));
         var _loc1_:UISkin = addChild(UIManager.getUISkin(TextureName.SUBTITLE)) as UISkin;
         _loc1_.x = 127;
         _loc1_.y = 10;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.GRADE_BAR_BG)) as UISkin;
         _loc2_.x = 67;
         _loc2_.y = 101;
         this._gradeBar = addChild(UIManager.getUISkin(TextureName.GRADE_BAR)) as UISkin;
         this._gradeMask = addChild(UIManager.getUISkin(TextureName.GRADE_BAR)) as UISkin;
         this._gradeMask.x = this._gradeBar.x = 73;
         this._gradeMask.y = this._gradeBar.y = 107;
         this._gradeBar.mask = this._gradeMask;
         this._gradeMask.width = 0;
         this._gradeW = 0;
         this._setInfoGradeNum(-1,"0");
         var _loc3_:UISkin = addChild(UIManager.getUISkin(TextureName.ANN_BG)) as UISkin;
         _loc3_.x = 38;
         _loc3_.y = 134;
         _loc3_.setSize(460,77);
         _loc3_.alpha = 0.6;
         this._infoDate = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._infoDate.x = 100;
         this._infoDate.y = 144;
         var _loc4_:Label = addChild(new Label(Globalization.getString(GL.INFO_DET),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc4_.x = 54;
         _loc4_.y = 166;
         _loc4_.wordWrap = true;
         _loc4_.width = 440;
         var _loc5_:Label = addChild(new Label(Globalization.getString(GL.INFO),TextFormatLib.format_0xFFFFFF_14px)) as Label;
         _loc5_.x = 162;
         this._goldAccumTXT = addChild(new Label("",TextFormatLib.format_0xFFF600_14px)) as Label;
         this._goldAccumTXT.x = 295;
         this._goldCoinTXT = addChild(new Label(Globalization.getString(GL.MONEY),TextFormatLib.format_0xFFF600_14px)) as Label;
         this._setgoldCoinTXTX();
         _loc5_.y = this._goldAccumTXT.y = this._goldCoinTXT.y = 212;
      }
      
      private function _setgoldCoinTXTX() : void
      {
         this._goldCoinTXT.x = this._goldAccumTXT.x + this._goldAccumTXT.width;
      }
      
      public function setInfoTipHitAndGradeNum(param1:Vector.<Vector.<String>>) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = int(param1.length);
         this._gradeW = this._gradeBar.width / _loc3_;
         this._infoDate.text = String(param1[0][6]);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = String(param1[_loc4_][1]);
            this._setInfoGradeNum(_loc4_,_loc2_);
            this._setInfoTipHit(_loc4_,_loc2_);
            _loc4_++;
         }
      }
      
      private function _setInfoGradeNum(param1:int, param2:String) : void
      {
         var _loc3_:Sprite = addChild(new Sprite()) as Sprite;
         var _loc4_:UISkin = UIManager.getUISkin(TextureName.GOLD_COIN);
         _loc3_.addChild(_loc4_);
         var _loc5_:Label = _loc3_.addChild(new Label(param2,TextFormatLib.format_0x00FF00_12px_verdana)) as Label;
         _loc5_.x = _loc4_.width;
         _loc5_.y = -3;
         _loc3_.x = this._gradeMask.x + (param1 + 1) * this._gradeW - (_loc3_.width >> 1);
         _loc3_.y = 116;
      }
      
      private function _setInfoTipHit(param1:int, param2:String, param3:Number = 62) : void
      {
         var _loc4_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc5_:Icon = _loc4_.addChild(new Icon()) as Icon;
         _loc5_.setData(UrlManager.getConsumptionTotalIMG("0" + (param1 + 1) + ".png"));
         _loc4_.setToolTip(StringUtil.substitute(Globalization.getString(GL.TIP),param2),UISprite.CENTER_MIDDLE);
         _loc4_.x = this._gradeMask.x + (param1 + 1) * this._gradeW - 28;
         var _loc6_:Number = 56;
         if(param1)
         {
            _loc6_ = 52;
         }
         _loc4_.y = _loc6_;
      }
      
      public function updateGoldAccumTXT(param1:String) : void
      {
         this._goldAccumTXT.text = param1;
         this._setgoldCoinTXTX();
      }
      
      public function setGradeMask(param1:int) : void
      {
         this._gradeMask.width = param1 * this._gradeW;
      }
   }
}

