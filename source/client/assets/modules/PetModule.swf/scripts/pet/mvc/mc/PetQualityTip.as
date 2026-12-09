package pet.mvc.mc
{
   import game.data.pet.PetData;
   import game.data.pet.PetSkillData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetQualityTip extends AbToolTipContainer
   {
      
      private var lineSkin1:UISkin;
      
      private var txt_lv:Label;
      
      private var txt_desc:Label;
      
      private var petDt:PetData;
      
      private var heritageSrc:Boolean;
      
      private var txt_notice:Label;
      
      public var quality_txt:Label;
      
      public var quality_num:Label;
      
      public var exp_txt:Label;
      
      public var exp_num:Label;
      
      public var grade_txt:Label;
      
      public var grade_num:Label;
      
      public var txt_name:Label;
      
      private var slot:SkillSlot;
      
      public var label_level:Label;
      
      public var txt_level:Label;
      
      public var label_nengli:Label;
      
      public var txt_nengli:Label;
      
      public var tianfu:Label;
      
      public var sp:UISprite;
      
      public function PetQualityTip()
      {
         super(UIManager.getUISkin("info_bg"));
         this.addUI();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function show(param1:Object = null) : void
      {
         this.petDt = param1.pet as PetData;
         this.refresh();
      }
      
      private function refresh() : void
      {
         var _loc1_:PetSkillData = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:IAffix = null;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         if(this.petDt)
         {
            _loc1_ = this.petDt.getNatural_skill();
            this.quality_num.text = this.petDt.quality.toString();
            this.quality_num.textColor = ItemQualityInfo.getQualityColor(this.petDt.quality);
            _loc2_ = int(this.petDt.expUpgradeID);
            _loc3_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc2_,this.petDt.lv + 1));
            this.exp_num.text = this.petDt.exp + "/" + _loc3_;
            this.grade_num.text = "Lv." + this.petDt.lv.toString();
            if(_loc1_)
            {
               this.tianfu.visible = true;
               this.txt_name.visible = true;
               this.slot.visible = true;
               this.txt_level.visible = true;
               this.txt_nengli.visible = true;
               this.label_level.visible = true;
               this.label_nengli.visible = true;
               this.lineSkin1.width = 175;
               this.txt_name.text = _loc1_.name.toString();
               this.slot.icon.setData(UrlManager.getPetSkillImgUrl(_loc1_.icon));
               this.txt_level.text = _loc1_.lv.toString();
               _loc4_ = "";
               _loc5_ = int(_loc1_.changePropertyID.length);
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = AffixManager.creatAffix(_loc1_.changePropertyID[_loc6_],_loc1_.increasePerLv[_loc6_]);
                  _loc4_ += _loc7_.print() + "\n";
                  _loc6_++;
               }
               this.txt_nengli.htmlText = _loc4_;
               resizeBackGroundSize(186,this.txt_nengli.y + this.txt_nengli.height + 10);
               this.txt_lv = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
               this.txt_lv.x = 1;
               this.txt_lv.y = 5;
               this.txt_lv.autoSize = "center";
               this.txt_lv.width = 180;
               if(this.petDt.type)
               {
                  this.txt_lv.text = "Lv." + this.petDt.lv.toString() + this.petDt.name + "(" + this.petDt.type + ")";
               }
               else
               {
                  this.txt_lv.text = "Lv." + this.petDt.lv.toString() + this.petDt.name;
               }
               this.txt_lv.textColor = ItemQualityInfo.getQualityColor(this.petDt.quality);
               this.sp.addChild(this.txt_lv);
            }
            else
            {
               this.lineSkin1.width = 140;
               this.tianfu.visible = false;
               this.txt_name.visible = false;
               this.slot.visible = false;
               this.txt_level.visible = false;
               this.txt_nengli.visible = false;
               this.label_level.visible = false;
               this.label_nengli.visible = false;
               resizeBackGroundSize(148,114);
               this.txt_lv = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
               this.txt_lv.x = 1;
               this.txt_lv.y = 5;
               this.txt_lv.autoSize = "center";
               this.txt_lv.width = 148;
               if(this.petDt.type)
               {
                  this.txt_lv.text = "Lv." + this.petDt.lv.toString() + this.petDt.name + "(" + this.petDt.type + ")";
               }
               else
               {
                  this.txt_lv.text = "Lv." + this.petDt.lv.toString() + this.petDt.name;
               }
               this.txt_lv.textColor = ItemQualityInfo.getQualityColor(this.petDt.quality);
               this.sp.addChild(this.txt_lv);
            }
         }
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      private function addUI() : void
      {
         this.sp = new UISprite();
         addChild(this.sp);
         this.lineSkin1 = UIManager.getUISkin("split_line");
         this.lineSkin1.x = 4;
         this.lineSkin1.y = 30;
         this.lineSkin1.width = 130;
         this.lineSkin1.height = 2;
         this.addChild(this.lineSkin1);
         this.quality_txt = new Label(Globalization.getString("infoMc.2"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.quality_txt.x = 5;
         this.quality_txt.y = 36;
         addChild(this.quality_txt);
         this.quality_num = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.quality_num.x = 50;
         this.quality_num.y = 36;
         addChild(this.quality_num);
         this.exp_txt = new Label(Globalization.getString("deputyPet.42"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.exp_txt.x = 5;
         this.exp_txt.y = 61;
         addChild(this.exp_txt);
         this.exp_num = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.exp_num.x = 50;
         this.exp_num.y = 61;
         addChild(this.exp_num);
         this.grade_txt = new Label(Globalization.getString("deputyPet.43"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.grade_txt.x = 5;
         this.grade_txt.y = 86;
         addChild(this.grade_txt);
         this.grade_num = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.grade_num.x = 50;
         this.grade_num.y = 86;
         addChild(this.grade_num);
         this.tianfu = new Label(Globalization.getString("deputyPet.44"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.tianfu.x = 5;
         this.tianfu.y = 111;
         addChild(this.tianfu);
         this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_name.x = 25;
         this.txt_name.y = 136;
         this.addChild(this.txt_name);
         this.slot = new SkillSlot();
         this.slot.setState();
         this.slot.x = 125;
         this.slot.y = 128;
         addChild(this.slot);
         this.label_level = new Label("[" + Globalization.dengji + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_level.x = 25;
         this.label_level.y = 161;
         this.addChild(this.label_level);
         this.txt_level = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_level.x = 76;
         this.txt_level.y = 161;
         this.addChild(this.txt_level);
         this.label_nengli = new Label("[" + Globalization.getString("pet.66") + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_nengli.x = 25;
         this.label_nengli.y = 181;
         this.addChild(this.label_nengli);
         this.txt_nengli = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_nengli.x = 76;
         this.txt_nengli.y = 181;
         this.addChild(this.txt_nengli);
      }
   }
}

