package blacksmith.ui.gemRefresh
{
   import blacksmith.mc.TreasurePropertyMC;
   import blacksmith.ui.refresh.RefreshPropertyComponentBase;
   import game.data.group.HeroDataUtil;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Gem;
   import game.manager.XmlManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GemRefreshPropertyComponent extends RefreshPropertyComponentBase
   {
      
      public function GemRefreshPropertyComponent(param1:Boolean = true)
      {
         super(param1);
      }
      
      override protected function showPropertyMc(param1:Item, param2:Boolean) : void
      {
         var propertyMc:TreasurePropertyMC = null;
         var sealId:int = 0;
         var maxStar:int = 0;
         var propertyName:String = null;
         var starNum:int = 0;
         var bindHeroId:int = 0;
         var cacheXml:XMLList = null;
         var affix:IAffix = null;
         var reinforceLv:int = 0;
         var reinforceLvStr:String = null;
         var item:Item = param1;
         var isShowNew:Boolean = param2;
         var itemTemp:Template_Gem = item.template as Template_Gem;
         var maxLayer:int = int(itemTemp.max_sealLayer);
         var openSealNum:int = int(Gem(item).openSealNum);
         var sealProperty:Object = Gem(item).seal;
         var sealReplaceProperty:Object = Gem(item).seal_general_fixed;
         var i:int = 0;
         while(i < MAX_PROPERTY_NUM)
         {
            sealId = 0;
            propertyMc = propertyMcArr[i];
            if(i < maxLayer)
            {
               this.addChild(propertyMc);
               if(i < openSealNum)
               {
                  maxStar = int(itemTemp.layerStarMax[i]);
                  if(Boolean(isShowNew) && Boolean(sealReplaceProperty) && sealReplaceProperty.hasOwnProperty(i + 1))
                  {
                     sealId = int(sealReplaceProperty[i + 1]);
                     if(propertyMc.replaceBtn)
                     {
                        propertyMc.replaceBtn.visible = true;
                     }
                  }
                  else if(Boolean(sealProperty) && sealProperty.hasOwnProperty(i + 1))
                  {
                     sealId = int(sealProperty[i + 1]);
                     if(propertyMc.replaceBtn)
                     {
                        propertyMc.replaceBtn.visible = false;
                     }
                  }
                  if(sealId != 0)
                  {
                     propertyName = "";
                     cacheXml = XmlManager.getXml("cachet").cachet.(@id == sealId);
                     affix = Gem(item).getSealPropertyByXml(cacheXml);
                     if(affix)
                     {
                        bindHeroId = int(cacheXml.@bindHero);
                        if(bindHeroId != 0)
                        {
                           propertyName += HeroDataUtil.indexHeroNameBytid(bindHeroId);
                        }
                        propertyName = affix.print();
                     }
                     else
                     {
                        propertyName = StringUtil.substitute(Globalization.getString("infoMc.65"),Math.floor(int(cacheXml.@noun_addRate) / 100));
                     }
                     starNum = int(cacheXml.@star_lv);
                     propertyMc.showProperty(0,propertyName,starNum,maxStar,true);
                  }
                  else if(propertyMc.propertyLayer == 1)
                  {
                     propertyMc.showProperty(1,"",0,maxStar,true);
                  }
                  else if(Boolean(sealProperty) && sealProperty.hasOwnProperty(propertyMc.propertyLayer - 1))
                  {
                     propertyMc.showProperty(1,"",0,maxStar,true);
                  }
                  else
                  {
                     propertyMc.showProperty(1,"",0,maxStar,false);
                  }
               }
               else
               {
                  reinforceLv = int(itemTemp.openSealNeedReinforce_lv[i]);
                  reinforceLvStr = StringUtil.substitute(Globalization.getString("treasureSmith.57"),reinforceLv);
                  propertyMc.showProperty(2,reinforceLvStr);
               }
            }
            else
            {
               propertyMc.parent && propertyMc.parent.removeChild(propertyMc);
            }
            i++;
         }
      }
      
      override protected function updateLayerProperty(param1:Item, param2:int, param3:Boolean = true) : void
      {
         var propertyName:String = null;
         var starNum:int = 0;
         var bindHeroId:int = 0;
         var cacheXml:XMLList = null;
         var affix:IAffix = null;
         var item:Item = param1;
         var layer:int = param2;
         var isOriginal:Boolean = param3;
         var itemTemp:Template_Gem = item.template as Template_Gem;
         var property:Object = isOriginal ? Gem(item).seal : Gem(item).seal_general_fixed;
         var sealId:int = int(property[layer]);
         var maxStar:int = int(itemTemp.layerStarMax[layer - 1]);
         var propertyMc:TreasurePropertyMC = propertyMcArr[layer - 1];
         if(sealId != 0)
         {
            propertyName = "";
            cacheXml = XmlManager.getXml("cachet").cachet.(@id == sealId);
            affix = Gem(item).getSealPropertyByXml(cacheXml);
            if(affix)
            {
               bindHeroId = int(cacheXml.@bindHero);
               if(bindHeroId != 0)
               {
                  propertyName += HeroDataUtil.indexHeroNameBytid(bindHeroId);
               }
               propertyName = affix.print();
            }
            else
            {
               propertyName = StringUtil.substitute(Globalization.getString("infoMc.65"),Math.floor(int(cacheXml.@noun_addRate) / 100));
            }
            starNum = int(cacheXml.@star_lv);
            propertyMc.showProperty(0,propertyName,starNum,maxStar,true);
         }
      }
      
      override public function setPropertyData(param1:Item, param2:int) : void
      {
         var _loc6_:TreasurePropertyMC = null;
         var _loc8_:int = 0;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:Template_Gem = param1.template as Template_Gem;
         var _loc4_:SlotItem = new SlotItem();
         _loc4_.item = param1;
         smithItemSlot.setItem(_loc4_);
         itemName.htmlText = StringUtil.substitute("{0} <font color=\'#00ff00\'>+{1}</font>",param1.name,Gem(param1).level);
         var _loc5_:int = int(_loc3_.max_sealLayer);
         if(propertyLabel)
         {
            propertyLabel.text = StringUtil.substitute("{0}/{1}",Gem(param1).openSealNum,_loc5_);
         }
         var _loc7_:int = 0;
         if(param2 == 1)
         {
            this.showPropertyMc(param1,false);
         }
         else if(param2 == 2)
         {
            _loc8_ = int(Gem(param1).needRepalceNum);
            allReplaceBtn.visible = _loc8_ <= 0 ? false : true;
            this.showPropertyMc(param1,true);
         }
      }
      
      public function isProterty(param1:Item, param2:Array) : Boolean
      {
         var property:Object = null;
         var layer:int = 0;
         var starNum:int = 0;
         var sealId:int = 0;
         var maxStar:int = 0;
         var cacheXml:XMLList = null;
         var propertyMc:TreasurePropertyMC = null;
         var item:Item = param1;
         var layerArr:Array = param2;
         var isALL:Boolean = false;
         var itemTemp:Template_Gem = item.template as Template_Gem;
         property = Gem(item).seal_general_fixed;
         for each(layer in layerArr)
         {
            property = Gem(item).seal_general_fixed;
            sealId = int(property[layer]);
            maxStar = int(itemTemp.layerStarMax[layer - 1]);
            cacheXml = XmlManager.getXml("cachet").cachet.(@id == sealId);
            starNum = int(cacheXml.@star_lv);
            if(starNum >= maxStar)
            {
               propertyMc = propertyMcArr[layer - 1];
               if(Boolean(property) && property.hasOwnProperty(layer))
               {
                  if(propertyMc.replaceBtn.visible)
                  {
                     isALL = true;
                     break;
                  }
               }
            }
         }
         return isALL;
      }
      
      override public function updateLayerBySmith(param1:Item, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:TreasurePropertyMC = null;
         if(param1 == null)
         {
            return;
         }
         if(param2 == null)
         {
            return;
         }
         allReplaceBtn.visible = true;
         var _loc3_:Object = Gem(param1).seal_general_fixed;
         for each(_loc4_ in param2)
         {
            _loc5_ = propertyMcArr[_loc4_ - 1];
            if(Boolean(_loc3_) && _loc3_.hasOwnProperty(_loc4_))
            {
               if(_loc5_.replaceBtn)
               {
                  _loc5_.replaceBtn.visible = true;
               }
               this.updateLayerProperty(param1,_loc4_,false);
            }
         }
      }
      
      override public function updateLayerByReplace(param1:Item, param2:Array, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:TreasurePropertyMC = null;
         var _loc7_:Boolean = false;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:Template_Gem = null;
         var _loc11_:int = 0;
         var _loc12_:TreasurePropertyMC = null;
         if(param1 == null)
         {
            return;
         }
         if(allReplaceBtn)
         {
            allReplaceBtn.visible = Gem(param1).needRepalceNum > 0 ? true : false;
         }
         var _loc4_:int = 0;
         for each(_loc5_ in param2)
         {
            _loc4_ = _loc5_ > _loc4_ ? _loc5_ : _loc4_;
            _loc6_ = propertyMcArr[_loc5_ - 1];
            if(_loc6_.replaceBtn)
            {
               _loc6_.replaceBtn.visible = false;
            }
            else
            {
               this.updateLayerProperty(param1,_loc5_);
            }
         }
         if(_loc4_ < Gem(param1).openSealNum)
         {
            _loc7_ = true;
            _loc8_ = Gem(param1).seal;
            _loc9_ = Gem(param1).seal_general_fixed;
            if(param3 == 1)
            {
               if(!_loc8_.hasOwnProperty(_loc4_ + 1))
               {
                  _loc7_ = false;
               }
            }
            else if(param3 == 2)
            {
               if(!_loc8_.hasOwnProperty(_loc4_ + 1) && !_loc9_.hasOwnProperty(_loc4_ + 1))
               {
                  _loc7_ = false;
               }
            }
            if(!_loc7_)
            {
               _loc10_ = param1.template as Template_Gem;
               _loc11_ = int(_loc10_.layerStarMax[_loc4_]);
               _loc12_ = propertyMcArr[_loc4_];
               _loc12_.showProperty(1,"",0,_loc11_,true);
            }
         }
      }
   }
}

