package game.modules.elementLevelUp.view.component
{
   import game.manager.UIManager;
   import game.modules.elementLevelUp.proxy.ElementLevelUpProxy;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BuyElementExpMC extends UISprite
   {
      
      public static const BG_HEIGHT:int = 86;
      
      private var _gradeId:int;
      
      private var _buyInfo:Array;
      
      public var buyBtn:Button;
      
      public function BuyElementExpMC(param1:Array, param2:int)
      {
         var _loc11_:String = null;
         super();
         if(param1 == null)
         {
            return;
         }
         this._buyInfo = param1;
         this._gradeId = param2;
         var _loc3_:UISkin = UIManager.getUISkin(param1[0]);
         if(param2 == 3)
         {
            _loc3_.x = -8;
         }
         else if(param2 == 4)
         {
            _loc3_.x = -16;
         }
         _loc3_.y = BG_HEIGHT - _loc3_.height >> 1;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("train_bg");
         _loc4_.setSize(45,18);
         _loc4_.x = 32;
         _loc4_.y = 60;
         this.addChild(_loc4_);
         var _loc5_:Label = new Label(String(param1[3]),TextFormatLib.format_0xffb932_12px,null,true);
         _loc5_.autoSize = "center";
         _loc5_.x = _loc4_.x;
         _loc5_.y = _loc4_.y;
         _loc5_.width = 45;
         this.addChild(_loc5_);
         this.buyBtn = new Button(param1[2],null,80,UIManager.getMultiUISkin(param1[1]));
         this.buyBtn.y = _loc4_.y + _loc4_.height + 5;
         this.addChild(this.buyBtn);
         var _loc6_:ElementLevelUpProxy = AppFacade.instance.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
         var _loc7_:int = _loc6_.getNumsByType(this._gradeId);
         if(_loc7_ == 0)
         {
            this.buyBtn.mouseEnabled = false;
            this.buyBtn.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            _loc11_ = StringUtil.substitute(Globalization.getString("element.16"),_loc7_,this._buyInfo[6]) + "\n";
            if(this._gradeId == 1)
            {
               _loc11_ += StringUtil.substitute(Globalization.getString("element.14"),this._buyInfo[4],this._buyInfo[3]);
            }
            else
            {
               _loc11_ += StringUtil.substitute(Globalization.getString("element.15"),this._buyInfo[4],this._buyInfo[3]);
            }
            this.buyBtn.setToolTip(_loc11_,UISprite.RIGHT_BOTTOM);
         }
         var _loc8_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc8_.setSize(85,18);
         _loc8_.y = this.buyBtn.y + this.buyBtn.height + 8;
         this.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin(param1[5]);
         _loc9_.x = 11;
         _loc9_.y = _loc8_.y + 2;
         this.addChild(_loc9_);
         var _loc10_:Label = new Label(String(param1[4]),TextFormatLib.format_0xffb932_12px);
         _loc10_.x = 32;
         _loc10_.y = _loc8_.y;
         this.addChild(_loc10_);
      }
      
      public function updateTipsTxt() : void
      {
         var _loc1_:ElementLevelUpProxy = AppFacade.instance.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
         var _loc2_:int = _loc1_.getNumsByType(this._gradeId);
         if(_loc2_ == 0)
         {
            this.buyBtn.mouseEnabled = false;
            this.buyBtn.filters = [FilterLib.enbaleFilter];
            return;
         }
         var _loc3_:String = StringUtil.substitute(Globalization.getString("element.16"),_loc2_,this._buyInfo[6]) + "\n";
         if(this._gradeId == 1)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("element.14"),this._buyInfo[4],this._buyInfo[3]);
         }
         else
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("element.15"),this._buyInfo[4],this._buyInfo[3]);
         }
         this.buyBtn.setTipText(_loc3_);
      }
      
      public function get gradeId() : int
      {
         return this._gradeId;
      }
   }
}

