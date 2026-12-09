package pet.mvc.mc
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.data.pet.PetSkillData;
   import game.manager.UIManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class PetNatureSkillUpMC extends Sprite
   {
      
      public static const TYPE1:String = "pre";
      
      public static const TYPE2:String = "next";
      
      public var txt_name:Label;
      
      public var txt_property:Label;
      
      private var _type:String;
      
      private var full:UISkin;
      
      public function PetNatureSkillUpMC(param1:String)
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc2_.setSize(156,228);
         addChild(_loc2_);
         this._type = param1;
         this.txt_name = createLabel("",8,10,132,this,"center",TextFormatLib.format_0xffed89_14px);
         _loc2_ = UIManager.getUISkin("line2");
         _loc2_.width = 144;
         _loc2_.x = 4;
         _loc2_.y = 32;
         addChild(_loc2_);
         var _loc3_:TextFormat = TextFormatLib.format_0x00FF00_12px;
         _loc3_.leading = 3;
         this.txt_property = createLabel("",8,37,132,this,"center",_loc3_,null,true);
         _loc3_.leading = 0;
      }
      
      public function setData(param1:PetSkillData) : void
      {
         var _loc5_:IAffix = null;
         this.full && this.full.parent && removeChild(this.full) && this.full.dispose();
         this.full = null;
         this.txt_name.htmlText = StringUtil.substitute(Globalization.getString("petSys.106"),"<font color=\'#00ff00\'>" + param1.lv + "</font>");
         var _loc2_:int = int(param1.changePropertyID.length);
         var _loc3_:String = "";
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = AffixManager.creatAffix(param1.changePropertyID[_loc4_],param1.increasePerLv[_loc4_]);
            _loc3_ += _loc5_.print() + "\n";
            _loc4_++;
         }
         this.txt_property.htmlText = _loc3_;
         if(this.txt_property.textHeight < 184)
         {
            this.txt_property.y = (184 - this.txt_property.textHeight) / 2 + 37;
         }
         else
         {
            this.txt_property.y = 37;
         }
      }
      
      private function parseAffixInfo(param1:Array, param2:Boolean = false) : String
      {
         var _loc5_:Array = null;
         if(param1 == null)
         {
            return "";
         }
         var _loc3_:int = int(param1.length);
         var _loc4_:String = "";
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = param1[_loc6_].split("|");
            _loc4_ += AffixManager.creatAffix(_loc5_[0],param2 ? 0 : Number(_loc5_[1])).print() + "\n";
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function levelFull() : void
      {
         this.txt_name.text = "";
         this.txt_property.text = "";
         this.full = this.full || UIManager.getUISkin("formation_fullStep");
         this.full.x = 24;
         this.full.y = 58;
         addChild(this.full);
      }
   }
}

