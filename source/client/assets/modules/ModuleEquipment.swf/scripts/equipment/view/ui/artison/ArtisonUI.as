package equipment.view.ui.artison
{
   import equipment.data.SmeltManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ArtisonUI extends Sprite
   {
      
      private var _artisonBg:UISkin;
      
      private var _artisonTitleBg:UISkin;
      
      private var _artisonTitle:Label;
      
      private var _artisonDesc:Label;
      
      private var _artisonNormalDesc:Array = [Globalization.gongjiangshuoming1,Globalization.gongjiangshuoming2,Globalization.gongjiangshuoming3,Globalization.gongjiangshuoming4,Globalization.gongjiangshuoming5,Globalization.gongjiangshuoming6];
      
      private var _artison:Array = [];
      
      public var artisanSwf:MovieClip;
      
      public function ArtisonUI()
      {
         super();
         this._artisonBg = UIManager.getUISkin("artisonBg");
         this._artisonBg.y = 11;
         this._artisonBg.width = 972;
         this._artisonBg.height = 149;
         this.addChild(this._artisonBg);
         this._artisonTitleBg = UIManager.getUISkin("title_bg");
         this._artisonTitleBg.x = 352;
         this._artisonTitleBg.width = 267;
         this._artisonTitleBg.height = 26;
         this.addChild(this._artisonTitleBg);
         this._artisonTitle = new Label(Globalization.gongjiang,TextFormatLib.format_0xFFB932_14px,null,true);
         this._artisonTitle.x = 360;
         this._artisonTitle.y = 3;
         this._artisonTitle.autoSize = "center";
         this._artisonTitle.width = 248;
         this.addChild(this._artisonTitle);
         this._artisonDesc = new Label(Globalization.gongjiangchongzhi,TextFormatLib.format_0xFFB932_12px);
         this._artisonDesc.x = 15;
         this._artisonDesc.y = 16;
         this.addChild(this._artisonDesc);
         this.artisanSwf = AssetManager.getMc("ArtisanLight");
         this.artisanSwf.gotoAndStop(1);
         this.addChild(this.artisanSwf);
      }
      
      public function initArtisonNormal(param1:int) : void
      {
         var _loc4_:ArtisonNormal = null;
         var _loc5_:ArtisonHigh = null;
         this._artison = [];
         var _loc2_:Array = SmeltManager.smeltArtisanInfoArr;
         var _loc3_:int = 0;
         while(_loc3_ < 8)
         {
            if(_loc2_[_loc3_].type <= 6)
            {
               _loc4_ = new ArtisonNormal();
               _loc4_.x = 34 + _loc3_ * 116;
               _loc4_.y = 36;
               this.addChild(_loc4_);
               _loc4_.type = _loc2_[_loc3_].type;
               _loc4_.artisonTypeName.text = _loc2_[_loc3_].name;
               _loc4_.artisonTypeIcon.setData(UrlManager.getEquipmentUrl(_loc2_[_loc3_].icon));
               _loc4_.artisonDesc.text = this._artisonNormalDesc[_loc3_];
               this._artison.push(_loc4_);
            }
            else
            {
               _loc5_ = new ArtisonHigh();
               _loc5_.x = 34 + _loc3_ * 116;
               _loc5_.y = 36;
               this.addChild(_loc5_);
               _loc5_.type = _loc2_[_loc3_].type;
               _loc5_.artisonTypeIcon.setData(UrlManager.getEquipmentUrl(_loc2_[_loc3_].icon));
               _loc5_.artisonTypeName.text = _loc2_[_loc3_].name;
               _loc5_.artisonDesc.wordWrap = true;
               this._artison.push(_loc5_);
               if(param1 >= _loc2_[_loc3_].openLevel)
               {
                  _loc5_.artisanLevelInfo.visible = false;
               }
               else
               {
                  _loc5_.artisanLevelInfo.visible = true;
                  _loc5_.artisanLevelInfo.text = StringUtil.substitute(Globalization.kaiqidengji,_loc2_[_loc3_].openLevel);
               }
               if(_loc2_[_loc3_].type == 7)
               {
                  _loc5_.artisonTypeName.textColor = 63231;
                  _loc5_.artisonDesc.text = Globalization.gongjiangshuoming7;
               }
               else if(_loc2_[_loc3_].type == 8)
               {
                  _loc5_.artisonTypeName.textColor = 15703552;
                  _loc5_.artisonDesc.text = Globalization.gongjiangshuoming8;
               }
            }
            _loc3_++;
         }
      }
      
      public function setArtisanLevel(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         for each(_loc2_ in this._artison)
         {
            _loc2_.artisonTypeIcon.filters = [FilterLib.enbaleFilter];
            if(_loc2_.type <= 6)
            {
               _loc2_.artisonTypeLv.text = Globalization.gongjiangweikai;
               _loc2_.artisonTypeName.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
            }
            if(param1 != null && param1.length != 0)
            {
               for each(_loc3_ in param1)
               {
                  if(_loc3_.type == _loc2_.type)
                  {
                     if(_loc2_.type <= 6)
                     {
                        _loc2_.artisonTypeLv.text = StringUtil.substitute(Globalization.gongjianglv,_loc3_.lv);
                        _loc2_.artisonTypeIcon.filters = [];
                        if(_loc3_.lv == 2)
                        {
                           _loc2_.artisonTypeName.textColor = 30986;
                        }
                        else if(_loc3_.lv == 3)
                        {
                           _loc2_.artisonTypeName.textColor = 63231;
                        }
                     }
                     else
                     {
                        _loc2_.artisonTypeIcon.filters = [];
                     }
                  }
               }
            }
         }
      }
      
      public function setArtisanSwfPos(param1:int) : void
      {
         var _loc2_:Object = null;
         for each(_loc2_ in this._artison)
         {
            if(_loc2_.type == param1)
            {
               this.artisanSwf.gotoAndPlay(2);
               this.artisanSwf.x = _loc2_.x + 47;
               this.artisanSwf.y = _loc2_.y + 50;
               break;
            }
         }
      }
      
      public function updateHignArtisanLv(param1:int) : void
      {
         var _loc2_:Array = SmeltManager.smeltArtisanInfoArr;
         var _loc3_:int = int(this._artison.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(this._artison[_loc4_].type >= 7)
            {
               if(param1 >= _loc2_[_loc4_].openLevel)
               {
                  this._artison[_loc4_].artisanLevelInfo.visible = false;
               }
            }
            _loc4_++;
         }
      }
   }
}

