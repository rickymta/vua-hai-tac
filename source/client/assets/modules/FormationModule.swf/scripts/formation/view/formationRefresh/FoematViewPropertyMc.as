package formation.view.formationRefresh
{
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FoematViewPropertyMc extends UISprite
   {
      
      private static const _LABEL_NUM_MAX:int = 5;
      
      public static var properyNameDic:Dictionary = new Dictionary();
      
      private var _bg:UISkin;
      
      private var _layerTitle:Label;
      
      private var _propertyLabelArr:Array = [];
      
      public function FoematViewPropertyMc()
      {
         super();
         this.initUI();
      }
      
      public static function getProperyNameById(param1:int) : String
      {
         var _loc2_:* = undefined;
         for(_loc2_ in properyNameDic)
         {
            if(_loc2_ == param1)
            {
               return properyNameDic[_loc2_];
            }
         }
         return "";
      }
      
      private function initUI() : void
      {
         var _loc4_:XML = null;
         var _loc5_:Label = null;
         var _loc6_:int = 0;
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
            _loc5_ = new Label("",TextFormatLib.format_0xFFF5CE_12px_leading2);
            _loc5_.x = 8 + _loc2_ * 108;
            _loc5_.y = 26;
            _loc5_.width = 108;
            this.addChild(_loc5_);
            this._propertyLabelArr.push(_loc5_);
            _loc2_++;
         }
         var _loc3_:XML = XmlManager.getXml("affix");
         for each(_loc4_ in _loc3_.children())
         {
            _loc6_ = int(_loc4_.@id);
            if(!properyNameDic[_loc6_])
            {
               properyNameDic[_loc6_] = _loc4_.@propertyName;
            }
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
            _loc6_ = getProperyNameById(param2[_loc4_]);
            this._propertyLabelArr[_loc4_ % _LABEL_NUM_MAX].appendText(_loc6_ + "\n");
            _loc4_++;
         }
         var _loc5_:int = Math.ceil(_loc3_ / _LABEL_NUM_MAX);
         this._bg.height = 30 + 18 * _loc5_;
      }
   }
}

