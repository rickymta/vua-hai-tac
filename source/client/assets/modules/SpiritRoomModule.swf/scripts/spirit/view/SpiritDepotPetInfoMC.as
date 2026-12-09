package spirit.view
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.utils.Dictionary;
   import game.data.spirit.SpiritData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.town.view.PetAvatar;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import util.Globalization;
   
   public class SpiritDepotPetInfoMC extends Sprite
   {
      
      public var title:Label;
      
      public var txt_lv:Label;
      
      public var icon:PetAvatar;
      
      public var txt_petname:Label;
      
      public var txt_exp:Label;
      
      public var bar:ProgressBar;
      
      public var btn_sell:Button;
      
      public var btn_getOutPet:Button;
      
      public var btn_changeEgg:Button;
      
      public var growBar:ProgressBar;
      
      public var txt_grow:Label;
      
      public var natureSkillIcon:SpiritSkillSlot;
      
      public var basePropLb:Label;
      
      public var extraPropLb:Label;
      
      public var curSpiritTid:String;
      
      public function SpiritDepotPetInfoMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(240,405);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("spiritRoomBg");
         _loc1_.x = 11;
         _loc1_.y = 28;
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("spirit.20"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = "center";
         this.title.x = 5;
         this.title.y = 3;
         this.title.width = 238;
         addChild(this.title);
         this.txt_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.autoSize = "right";
         this.txt_lv.x = 15 + 25;
         this.txt_lv.y = 34;
         this.txt_lv.width = 55;
         addChild(this.txt_lv);
         this.txt_petname = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.txt_petname.x = 72 + 25;
         this.txt_petname.y = 34;
         addChild(this.txt_petname);
         this.natureSkillIcon = new SpiritSkillSlot(null,true);
         this.natureSkillIcon.x = this.txt_petname.x + 80;
         this.natureSkillIcon.y = this.txt_petname.y + 10;
         addChild(this.natureSkillIcon);
         this.icon = new PetAvatar();
         this.icon.x = 100;
         this.icon.y = 158 + 65;
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.setSize(66,26);
         _loc1_.x = 4;
         _loc1_.y = 212 + 5;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("spiritRoom.5"),TextFormatLib.format_0xffed89_12px);
         _loc2_.x = 16 - 7;
         _loc2_.y = 216 + 4;
         addChild(_loc2_);
         this.basePropLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.basePropLb.x = _loc2_.x + 35;
         this.basePropLb.y = _loc2_.y + 27;
         addChild(this.basePropLb);
         this.extraPropLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.extraPropLb.x = _loc2_.x + 20;
         this.extraPropLb.y = this.basePropLb.y + 60;
         this.extraPropLb.width = 225;
         this.extraPropLb.multiline = true;
         addChild(this.extraPropLb);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.setSize(66,26);
         _loc1_.x = 4;
         _loc1_.y = 212 + 62 + 5;
         addChild(_loc1_);
         var _loc3_:Label = new Label(Globalization.getString("spiritRoom.6"),TextFormatLib.format_0xffed89_12px);
         _loc3_.x = _loc2_.x;
         _loc3_.y = 216 + 62 + 4;
         addChild(_loc3_);
         this.bar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar.width = 132;
         this.bar.x = 24 + 30;
         this.bar.y = 196;
         addChild(this.bar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 22 + 30;
         _loc1_.y = 193;
         addChild(_loc1_);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 28 + 30;
         this.txt_exp.y = 191;
         this.txt_exp.width = 120;
         addChild(this.txt_exp);
         this.growBar = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"));
         this.growBar.width = 132;
         this.growBar.x = 24;
         this.growBar.y = 196;
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 22;
         _loc1_.y = 193;
         this.txt_grow = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_grow.autoSize = TextFieldAutoSize.CENTER;
         this.txt_grow.x = 28;
         this.txt_grow.y = 191;
         this.txt_grow.width = 120;
         this.btn_sell = new Button(Globalization.getString("spiritRoom.7"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_sell.setTextOffset(0,-2);
         this.btn_sell.y = 420 - 42;
         addChild(this.btn_sell);
         this.btn_getOutPet = new Button(Globalization.getString("spiritRoom.8"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_getOutPet.setTextOffset(0,-2);
         this.btn_getOutPet.x = 8;
         this.btn_getOutPet.y = this.btn_sell.y;
         addChild(this.btn_getOutPet);
         this.btn_sell.x = this.btn_getOutPet.x + 70;
         this.btn_changeEgg = new Button(Globalization.getString("spiritRoom.9"),TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_changeEgg.setTextOffset(0,-2);
         this.btn_changeEgg.x = this.btn_sell.x + 70;
         this.btn_changeEgg.y = this.btn_sell.y;
         addChild(this.btn_changeEgg);
      }
      
      public function setPropLb(param1:SpiritData) : void
      {
         var curData:SpiritData = null;
         var genxmlList:XMLList = null;
         var basePropertyStr:String = null;
         var baseProArr:Array = null;
         var growStr:String = null;
         var affix:IAffix = null;
         var extraStr:String = null;
         var extraArr:Array = null;
         var extraIdArr:Array = null;
         var maxPropNum:int = 0;
         var t:int = 0;
         var data:SpiritData = param1;
         curData = data;
         this.curSpiritTid = curData.id;
         genxmlList = XmlManager.geniusXml.children().(@id == curData.id);
         basePropertyStr = genxmlList.attribute("base_property");
         baseProArr = basePropertyStr.split("|");
         growStr = genxmlList.attribute("grow_property");
         affix = AffixManager.creatAffix(baseProArr[0],int(baseProArr[1]) + int(growStr) * (curData.level - 1));
         this.basePropLb.htmlText = affix.print();
         extraStr = genxmlList.attribute("extra_pro_need_level");
         extraArr = extraStr.split("|");
         extraIdArr = String(genxmlList.attribute("extra_property_num")).split("|");
         maxPropNum = 0;
         if(curData.level < int(extraArr[0]))
         {
            this.extraPropLb.text = Globalization.getString("spiritRoom.10");
            maxPropNum = 0;
         }
         else if(curData.level >= int(extraArr[extraArr.length - 1]))
         {
            maxPropNum = extraArr.length - 1;
            this.extraPlab(maxPropNum,extraIdArr);
         }
         else
         {
            t = 0;
            while(t < extraArr.length - 1)
            {
               if(curData.level >= extraArr[t] && curData.level < extraArr[t + 1])
               {
                  maxPropNum = t;
                  break;
               }
               t++;
            }
            this.extraPlab(maxPropNum,extraIdArr);
         }
      }
      
      private function extraPlab(param1:int, param2:Array) : void
      {
         var m:int;
         var affix:IAffix = null;
         var str:String = null;
         var n:String = null;
         var curId:int = 0;
         var curPropid:int = 0;
         var proAddValue:int = 0;
         var maxNum:int = param1;
         var idArr:Array = param2;
         var curMaxNum:int = maxNum + 1;
         var propIdArr:Array = idArr;
         var curDic:Dictionary = new Dictionary();
         var y:int = 0;
         while(y < curMaxNum)
         {
            curId = int(propIdArr[y]);
            curPropid = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_id"));
            proAddValue = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_num"));
            if(curDic[curPropid])
            {
               curDic[curPropid] = int(curDic[curPropid]) + proAddValue;
            }
            else
            {
               curDic[curPropid] = int(proAddValue);
            }
            y++;
         }
         m = 0;
         for(n in curDic)
         {
            affix = AffixManager.creatAffix(int(n),Number(curDic[n]));
            if(m % 2 == 0)
            {
               if(m == 0)
               {
                  str = affix.print() + "  ";
               }
               else
               {
                  str += affix.print() + "  ";
               }
            }
            else
            {
               str += affix.print() + "\n";
            }
            m++;
         }
         this.extraPropLb.htmlText = str;
      }
   }
}

