package petRoomModule.view.ui
{
   import flash.display.Sprite;
   import game.data.pet.PetSkillData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class PetSkillToolTip extends AbToolTipContainer
   {
      
      public var lineSkin1:UISkin;
      
      public var lineSkin2:UISkin;
      
      public var txt_name:Label;
      
      public var label_level:Label;
      
      public var txt_level:Label;
      
      public var label_nengli:Label;
      
      public var txt_nengli:Label;
      
      public var txt_desc:Label;
      
      public var lineSkin3:UISkin;
      
      public var txt_notice:Label;
      
      private var skillDt:PetSkillData;
      
      private var slot:PetSkillSolt;
      
      private var noticeSp:Sprite;
      
      public function PetSkillToolTip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         this.addUI();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function show(param1:Object = null) : void
      {
         this.skillDt = param1 as PetSkillData;
         this.refresh();
      }
      
      private function refresh() : void
      {
         var _loc4_:IAffix = null;
         this.txt_name.text = this.skillDt.name;
         this.txt_level.text = this.skillDt.lv.toString();
         var _loc1_:String = "";
         var _loc2_:int = int(this.skillDt.changePropertyID.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = AffixManager.creatAffix(this.skillDt.changePropertyID[_loc3_],this.skillDt.increasePerLv[_loc3_] * this.skillDt.lv);
            _loc1_ += _loc4_.print() + "\n";
            _loc3_++;
         }
         this.txt_nengli.htmlText = _loc1_;
         this.lineSkin2.y = this.txt_nengli.y + this.txt_nengli.textHeight + 5;
         this.txt_desc.y = this.lineSkin2.y + 5;
         this.slot.icon.setData(UrlManager.getPetSkillImgUrl(this.skillDt.icon));
         if(this.skillDt.lock)
         {
            this.noticeSp.y = this.txt_desc.y + this.txt_desc.textHeight + 4;
            addChild(this.noticeSp);
            resizeBackGroundSize(145,this.noticeSp.y + this.noticeSp.height + 6);
         }
         else
         {
            this.noticeSp.parent && removeChild(this.noticeSp);
            resizeBackGroundSize(145,this.txt_desc.y + this.txt_desc.textHeight + 6);
         }
      }
      
      private function addUI() : void
      {
         this.lineSkin1 = UIManager.getUISkin("split_line");
         this.lineSkin1.x = 4;
         this.lineSkin1.y = 40;
         this.lineSkin1.width = 130;
         this.lineSkin1.height = 2;
         this.addChild(this.lineSkin1);
         this.lineSkin2 = UIManager.getUISkin("split_line");
         this.lineSkin2.x = 4;
         this.lineSkin2.y = 106;
         this.lineSkin2.width = 130;
         this.lineSkin2.height = 2;
         this.lineSkin2.visible = false;
         this.addChild(this.lineSkin2);
         this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_name.x = 5;
         this.txt_name.y = 5;
         this.addChild(this.txt_name);
         this.slot = new PetSkillSolt();
         this.slot.setState();
         this.slot.x = 105;
         this.slot.y = 5;
         addChild(this.slot);
         this.label_level = new Label("[" + Globalization.dengji + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_level.x = 5;
         this.label_level.y = 46;
         this.addChild(this.label_level);
         this.txt_level = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_level.x = 56;
         this.txt_level.y = 46;
         this.addChild(this.txt_level);
         this.label_nengli = new Label("[" + Globalization.getString("pet.66") + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_nengli.x = 5;
         this.label_nengli.y = 66;
         this.addChild(this.label_nengli);
         this.txt_nengli = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_nengli.x = 28;
         this.txt_nengli.y = 86;
         this.addChild(this.txt_nengli);
         this.txt_desc = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_desc.x = 5;
         this.txt_desc.y = 110;
         this.txt_desc.multiline = true;
         this.txt_desc.wordWrap = true;
         this.txt_desc.width = 130;
         this.addChild(this.txt_desc);
         this.txt_desc.visible = false;
         resizeBackGroundSize(140,this.height);
         this.noticeSp = new Sprite();
         this.lineSkin3 = UIManager.getUISkin("split_line");
         this.lineSkin3.x = 4;
         this.lineSkin3.width = 128;
         this.lineSkin3.height = 2;
         this.lineSkin3.visible = false;
         this.noticeSp.addChild(this.lineSkin3);
         this.txt_notice = new Label(Globalization.getString("pet.67"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice.x = 5;
         this.txt_notice.y = 2;
         this.txt_notice.multiline = true;
         this.txt_notice.wordWrap = true;
         this.txt_notice.width = 130;
         this.noticeSp.addChild(this.txt_notice);
      }
   }
}

