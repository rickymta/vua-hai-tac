package game.modules.seaSoul.manager
{
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import game.data.MainData;
   import game.data.seaSoul.SeaSoulData;
   import game.data.tech.AffixType;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.seaSoul.view.ui.SeaSoulTipsInfo;
   import mmo.ui.control.UISkin;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SeaSoulManager
   {
      
      private static var _rec:Rectangle;
      
      public static var addPropertyTips:SeaSoulTipsInfo = new SeaSoulTipsInfo();
      
      public static const SONPALACE_MAX:int = 10;
      
      public static const SEAFISH_MAX:int = 10;
      
      public static const CONSUME_ITEM_MAX:int = 3;
      
      public static const START_PLAY:String = "game.modules.seaSoul.manager.START_PLAY";
      
      public static const END_PLAY:String = "game.modules.seaSoul.manager.END_PLAY";
      
      public function SeaSoulManager()
      {
         super();
      }
      
      public static function getBigPalaceInfoById(param1:int) : PalaceBigInfo
      {
         var xmlInfo:XML = null;
         var id:int = param1;
         xmlInfo = XmlManager.getXml("palaceBig").children().(@id == id)[0];
         if(xmlInfo == null)
         {
            return null;
         }
         return new PalaceBigInfo(xmlInfo);
      }
      
      public static function getPalaceInfoById(param1:int) : PalaceInfo
      {
         var xmlInfo:XML = null;
         var id:int = param1;
         xmlInfo = XmlManager.getXml("palace").children().(@id == id)[0];
         if(xmlInfo == null)
         {
            return null;
         }
         return new PalaceInfo(xmlInfo);
      }
      
      public static function getStarfishInfoById(param1:int) : StarfishInfo
      {
         var xmlInfo:XML = null;
         var id:int = param1;
         xmlInfo = XmlManager.getXml("starfish").children().(@id == id)[0];
         if(xmlInfo == null)
         {
            return null;
         }
         return new StarfishInfo(xmlInfo);
      }
      
      public static function getSeaSoulNeedItem() : Array
      {
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc1_:Array = [];
         var _loc2_:XML = XmlManager.getXml("seaSoul").children()[0];
         var _loc3_:Array = String(_loc2_.@item).split(",");
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = {};
            _loc5_.tempId = int(_loc4_.split("|")[0]);
            _loc5_.num = int(_loc4_.split("|")[1]);
            _loc5_.cost = int(_loc4_.split("|")[2]);
            _loc1_.push(_loc5_);
         }
         return _loc1_;
      }
      
      public static function getRefineSeaSoulCost(param1:int) : int
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         param1 = param1 <= 0 ? 0 : param1;
         var _loc2_:XML = XmlManager.getXml("seaSoul").children()[0];
         var _loc3_:Array = String(_loc2_.@item).split(",");
         var _loc4_:int = 0;
         for each(_loc5_ in _loc3_)
         {
            _loc6_ = _loc5_.split("|");
            _loc7_ = int(_loc6_[0]);
            _loc8_ = MainData.getInstance().bagData.userBag.numItems(_loc7_);
            _loc9_ = int(_loc6_[1]) * param1;
            if(_loc8_ < _loc9_)
            {
               _loc10_ = _loc9_ - _loc8_;
               _loc4_ += _loc10_ * int(_loc6_[2]);
            }
         }
         return _loc4_;
      }
      
      public static function getRefineTips(param1:int) : String
      {
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc2_:Array = SeaSoulManager.getSeaSoulNeedItem();
         var _loc3_:int = SeaSoulManager.getRefineSeaSoulCost(param1);
         var _loc4_:XML = XmlManager.getXml("seaSoul").children()[0];
         var _loc5_:Array = String(_loc4_.@item).split(",");
         var _loc6_:String = Globalization.getString("seaSoul.11");
         for each(_loc7_ in _loc5_)
         {
            _loc8_ = _loc7_.split("|");
            _loc9_ = int(_loc8_[0]);
            _loc10_ = MessageReceive.getItemColorName(_loc9_);
            _loc11_ = int(_loc8_[1]) * param1;
            _loc12_ = MainData.getInstance().bagData.userBag.numItems(_loc9_);
            _loc13_ = _loc12_ >= _loc11_ ? _loc11_ : _loc12_;
            if(_loc13_ > 0)
            {
               _loc6_ += StringUtil.substitute(Globalization.getString("seaSoul.12"),_loc10_,_loc13_);
            }
         }
         if(_loc3_ > 0)
         {
            _loc6_ += StringUtil.substitute(Globalization.getString("sail.38"),_loc3_);
         }
         _loc6_ += StringUtil.substitute(Globalization.getString("seaSoul.13"),param1);
         return _loc3_ > 0 ? Globalization.getString("seaSoul.41") + _loc6_ : _loc6_;
      }
      
      public static function getLightenStarfishCost(param1:int) : int
      {
         var _loc9_:int = 0;
         var _loc10_:StarfishInfo = null;
         var _loc2_:SeaSoulData = MainData.getInstance().seaSoulData;
         var _loc3_:PalaceInfo = SeaSoulManager.getPalaceInfoById(_loc2_.curPalaceId);
         if(!_loc3_)
         {
            return 0;
         }
         var _loc4_:Array = _loc3_.starfishIds;
         var _loc5_:int = _loc4_.indexOf(_loc2_.curStarfishId);
         var _loc6_:int = _loc4_.indexOf(param1);
         var _loc7_:Array = _loc4_.slice(_loc5_,_loc6_ + 1);
         if(!_loc7_)
         {
            return 0;
         }
         var _loc8_:int = 0;
         for each(_loc9_ in _loc7_)
         {
            _loc10_ = SeaSoulManager.getStarfishInfoById(_loc9_);
            _loc8_ += _loc10_.lightenCost;
         }
         return _loc8_;
      }
      
      public static function getPropertyImage(param1:int) : BitmapData
      {
         var _loc3_:BitmapData = null;
         var _loc5_:UISkin = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:String = null;
         if(!_rec)
         {
            _rec = new Rectangle();
         }
         var _loc2_:String = "+" + param1.toString();
         var _loc4_:int = _loc2_.length;
         var _loc6_:Vector.<UISkin> = new Vector.<UISkin>();
         var _loc9_:int = 0;
         while(_loc9_ < _loc4_)
         {
            _loc11_ = _loc2_.charAt(_loc9_);
            _loc5_ = _loc11_ == "+" ? UIManager.getUISkin("seaSoulPlus") : UIManager.getUISkin("seaSoulNum" + _loc11_);
            _loc6_.push(_loc5_);
            _loc7_ += _loc5_.width;
            if(_loc5_.height > _loc8_)
            {
               _loc8_ = _loc5_.height;
            }
            _loc9_++;
         }
         _loc3_ = new BitmapData(_loc7_,_loc8_,true,16777215);
         var _loc10_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            if(_loc9_ > 0)
            {
               _loc10_ += _loc6_[_loc9_ - 1].bitmapData.rect.width;
            }
            _rec.x = _loc10_;
            if(_loc8_ == _loc6_[_loc9_].bitmapData.height)
            {
               _rec.y = 0;
            }
            else
            {
               _rec.y = Math.round((_loc8_ - _loc6_[_loc9_].bitmapData.height) / 2);
            }
            _rec.width = _loc6_[_loc9_].bitmapData.rect.width;
            _rec.height = _loc6_[_loc9_].bitmapData.rect.height;
            _loc3_.setVector(_rec,_loc6_[_loc9_].bitmapData.getVector(_loc6_[_loc9_].bitmapData.rect));
            _loc9_++;
         }
         return _loc3_;
      }
      
      public static function getIndexByPropertyId(param1:int) : int
      {
         switch(param1)
         {
            case AffixType.type1:
            case AffixType.type2:
               return 0;
            case AffixType.type6:
            case AffixType.type25:
               return 5;
            case AffixType.type7:
            case AffixType.type27:
               return 1;
            case AffixType.type8:
            case AffixType.type29:
               return 3;
            case AffixType.type9:
            case AffixType.type26:
               return 6;
            case AffixType.type10:
            case AffixType.type28:
               return 2;
            case AffixType.type11:
            case AffixType.type30:
               return 4;
            default:
               return 0;
         }
      }
   }
}

