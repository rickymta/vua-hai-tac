package pet.mvc.mc
{
   import flash.text.TextFormat;
   import game.data.pet.PetData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetQualityFreshTip extends AbToolTipContainer
   {
      
      private var lineSkin1:UISkin;
      
      private var txt_lv:Label;
      
      private var txt_desc:Label;
      
      private var petDt:PetData;
      
      private var heritageSrc:Boolean;
      
      private var txt_notice:Label;
      
      public function PetQualityFreshTip()
      {
         super(UIManager.getUISkin("info_bg"));
         this.addUI();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function show(param1:Object = null) : void
      {
         this.petDt = param1.pet as PetData;
         this.heritageSrc = param1.isHeritage;
         this.refresh();
      }
      
      private function refresh() : void
      {
         this.txt_lv.text = "Lv." + this.petDt.lv.toString() + this.petDt.name;
         this.txt_lv.textColor = ItemQualityInfo.getQualityColor(this.petDt.quality);
         this.txt_notice.text = "";
         this.txt_desc.y = 35;
         var _loc1_:String = "";
         if(this.heritageSrc)
         {
            _loc1_ += StringUtil.substitute(Globalization.getString("petSys.105"),this.localValue(this.petDt.heritageNum)) + "\n";
         }
         else
         {
            _loc1_ += StringUtil.substitute(Globalization.getString("petSys.103"),this.localValue(this.petDt.beHeritageNum)) + "\n";
         }
         _loc1_ += StringUtil.substitute(Globalization.getString("petSys.104"),this.localValue(this.petDt.grow_up_lv)) + "\n" + StringUtil.substitute(Globalization.getString("petSys.71"),this.localValue(this.petDt.pow_cur)) + "\n" + StringUtil.substitute(Globalization.getString("petSys.72"),this.localValue(this.petDt.sen_cur)) + "\n" + StringUtil.substitute(Globalization.getString("petSys.73"),this.localValue(this.petDt.int_cur)) + "\n" + StringUtil.substitute(Globalization.getString("petSys.74"),this.localValue(this.petDt.phy_cur)) + "\n";
         this.txt_desc.htmlText = _loc1_;
         resizeBackGroundSize(140,this.txt_desc.y + this.txt_desc.textHeight + 10);
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      private function addUI() : void
      {
         this.txt_lv = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.autoSize = "center";
         this.txt_lv.x = 5;
         this.txt_lv.y = 5;
         this.txt_lv.width = 130;
         this.addChild(this.txt_lv);
         this.lineSkin1 = UIManager.getUISkin("split_line");
         this.lineSkin1.x = 4;
         this.lineSkin1.y = 30;
         this.lineSkin1.width = 130;
         this.lineSkin1.height = 2;
         this.addChild(this.lineSkin1);
         this.txt_notice = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice.x = 5;
         this.txt_notice.y = 35;
         this.addChild(this.txt_notice);
         var _loc1_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc1_.leading = 5;
         this.txt_desc = new Label("",_loc1_,[FilterLib.glow_0x272727]);
         _loc1_.leading = 0;
         this.txt_desc.x = 5;
         this.txt_desc.y = 60;
         this.txt_desc.multiline = true;
         this.txt_desc.wordWrap = true;
         this.txt_desc.width = 130;
         this.addChild(this.txt_desc);
      }
   }
}

