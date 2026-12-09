package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import game.data.group.HeroPropertyADT;
   import game.manager.UIManager;
   import game.modules.seeObjectInfo.command.OtherHeroData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public final class OtherHeroPreciouseTootip extends AbToolTipContainer
   {
      
      private var hid:uint;
      
      private var titleLabel:Label;
      
      private var levelLabel:Label;
      
      private var levelValue:Label;
      
      private var addPropertyLabel:Label;
      
      private var addPropertyValue:Label;
      
      private var spliteSkin:UISkin;
      
      public function OtherHeroPreciouseTootip(param1:UISkin = null)
      {
         super(param1);
         resizeBackGroundSize(222,105);
         this.addUI();
      }
      
      override public function show(param1:Object = null) : void
      {
         var _loc3_:Vector.<HeroPropertyADT> = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc2_:OtherHeroData = param1 as OtherHeroData;
         if(_loc2_)
         {
            this.levelValue.text = _loc2_.preciousLevelString;
            if(_loc2_.isRole)
            {
               this.titleLabel.text = Globalization.getString("hero.107");
               this.levelLabel.text = Globalization.getString("hero.110") + ": ";
            }
            else
            {
               this.titleLabel.text = Globalization.getString("hero.30");
               this.levelLabel.text = Globalization.getString("hero.39") + ": ";
            }
            _loc3_ = _loc2_.preciouseAddPropertiesList;
            _loc4_ = int(_loc3_.length);
            _loc5_ = "";
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               if(_loc6_ == 2)
               {
                  _loc5_ += "\n";
               }
               _loc5_ += HTMLForTextField.getFontTag(_loc3_[_loc6_].propertyName + ":" + _loc3_[_loc6_].propertyValue,65280,12) + "  ";
               _loc6_++;
            }
            if(_loc4_ > 0)
            {
               this.addPropertyValue.htmlText = _loc5_;
            }
            else
            {
               this.addPropertyValue.htmlText = Globalization.getString("user.8");
            }
            if(this.addPropertyValue.width >= 115)
            {
               this.bgSkin.width = 250;
            }
         }
      }
      
      private function addUI() : void
      {
         this.spliteSkin = UIManager.getUISkin("split_line");
         this.spliteSkin.width = 200;
         this.spliteSkin.x = 10;
         this.spliteSkin.y = 35;
         this.addChild(this.spliteSkin);
         this.titleLabel = new Label(Globalization.getString("hero.30"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.titleLabel.x = 90;
         this.titleLabel.y = 14;
         this.addChild(this.titleLabel);
         this.levelLabel = new Label(Globalization.getString("hero.39") + ": ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.levelLabel.x = 14;
         this.levelLabel.y = 42;
         this.addChild(this.levelLabel);
         this.levelValue = new Label("Lv.0",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.levelValue.x = 100;
         this.levelValue.y = 42;
         this.addChild(this.levelValue);
         this.addPropertyLabel = new Label(Globalization.getString("hero.32") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addPropertyLabel.x = 14;
         this.addPropertyLabel.y = 62;
         this.addChild(this.addPropertyLabel);
         this.addPropertyValue = new Label("1000" + Globalization.getString("sail.52"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.addPropertyValue.x = 100;
         this.addPropertyValue.y = 62;
         this.addChild(this.addPropertyValue);
      }
   }
}

