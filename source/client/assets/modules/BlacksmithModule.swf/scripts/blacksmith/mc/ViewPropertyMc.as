package blacksmith.mc
{
   import blacksmith.manage.TreasureSmithManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ViewPropertyMc extends UISprite
   {
      
      private static const _LABEL_NUM_MAX:int = 5;
      
      private var _bg:UISkin;
      
      private var _layerTitle:Label;
      
      private var _propertyLabelArr:Array = [];
      
      public function ViewPropertyMc()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc3_:Label = null;
         this._bg = UIManager.getUISkin("board_bg");
         this._bg.width = 590;
         this.addChild(this._bg);
         this._layerTitle = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px);
         this._layerTitle.x = 8;
         this._layerTitle.y = 3;
         this.addChild(this._layerTitle);
         var _loc1_:UISkin = UIManager.getUISkin("split_line");
         _loc1_.width = 572;
         _loc1_.x = 6;
         _loc1_.y = 22;
         this.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < _LABEL_NUM_MAX)
         {
            _loc3_ = new Label("",TextFormatLib.format_0xFFF5CE_12px_leading2);
            _loc3_.x = 8 + _loc2_ * 108;
            _loc3_.y = 26;
            _loc3_.width = 108;
            this.addChild(_loc3_);
            this._propertyLabelArr.push(_loc3_);
            _loc2_++;
         }
      }
      
      public function setPropetyData(param1:int, param2:Array) : void
      {
         var _loc6_:String = null;
         this._layerTitle.text = StringUtil.substitute(Globalization.getString("treasureSmith.60"),param1);
         var _loc3_:int = int(param2.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = TreasureSmithManager.getProperyNameById(param2[_loc4_]);
            this._propertyLabelArr[_loc4_ % _LABEL_NUM_MAX].appendText(_loc6_ + "\n");
            _loc4_++;
         }
         var _loc5_:int = Math.ceil(_loc3_ / _LABEL_NUM_MAX);
         this._bg.height = 30 + 18 * _loc5_;
      }
   }
}

