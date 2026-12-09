package petRoomModule.view.ui
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PetAddPropertySp extends UISprite
   {
      
      private var infoBg:UISkin;
      
      private var infoTitLb:Label;
      
      private var curT:Label;
      
      public var curVauleL:Label;
      
      private var nextT:Label;
      
      public var nextValueL:Label;
      
      public var awardLb:Label;
      
      public var affixArr:Array = [];
      
      private var addBg:UISkin;
      
      private var txtBg:UISkin;
      
      private var line:UISkin;
      
      public function PetAddPropertySp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.infoBg = UIManager.getUISkin("pane_bg");
         this.infoBg.width = 145;
         this.infoBg.height = 185;
         this.infoBg.x = 5;
         this.infoBg.y = 5;
         addChild(this.infoBg);
         this.infoTitLb = new Label(Globalization.getString("hero.32"),TextFormatLib.format_0xebce82_12px,null,true);
         this.infoTitLb.x = this.infoBg.x;
         this.infoTitLb.y = this.infoBg.y + 2;
         this.infoTitLb.autoSize = "center";
         this.infoTitLb.width = 145;
         addChild(this.infoTitLb);
         this.line = UIManager.getUISkin("line");
         this.line.width = 130;
         this.line.x = 13;
         this.line.y = this.infoTitLb.y + 170;
         addChild(this.line);
         this.line = UIManager.getUISkin("split_line2");
         this.line.width = 130;
         this.line.x = 13;
         this.line.y = this.infoTitLb.y + 47;
         addChild(this.line);
         this.curT = new Label(Globalization.getString("petRoom.7"),TextFormatLib.format_0xebce82_12px);
         this.curT.x = 13;
         this.curT.y = this.infoTitLb.y + 23;
         this.addBg = UIManager.getUISkin("cardExchangeBg");
         this.addBg.x = 12;
         this.addBg.width = 65;
         this.addBg.y = this.curT.y - 2;
         addChild(this.addBg);
         addChild(this.curT);
         this.curVauleL = new Label("",TextFormatLib.format_0xffb932_12px);
         this.curVauleL.x = this.curT.x + 12;
         this.curVauleL.y = this.curT.y + 25;
         this.curVauleL.width = 130;
         this.curVauleL.textColor = 65280;
         this.curVauleL.autoSize = "center";
         this.curVauleL.wordWrap = true;
         this.curVauleL.multiline = true;
         addChild(this.curVauleL);
         this.txtBg = UIManager.getUISkin("text_bg");
         this.txtBg.setSize(153,55);
         this.txtBg.x = 2;
         this.txtBg.y = this.infoTitLb.y + 190;
         addChild(this.txtBg);
         this.awardLb = new Label("",TextFormatLib.format_0xebce82_12px);
         this.awardLb.x = 8;
         this.awardLb.y = this.txtBg.y + 10;
         this.awardLb.width = 155;
         this.awardLb.wordWrap = true;
         this.awardLb.multiline = true;
         addChild(this.awardLb);
         this.infoBg = UIManager.getUISkin("pane_bg");
         this.infoBg.width = 145;
         this.infoBg.height = 185;
         this.infoBg.x = 5;
         this.infoBg.y = 260;
         addChild(this.infoBg);
         this.infoTitLb = new Label(Globalization.getString("hero.32"),TextFormatLib.format_0xebce82_12px,null,true);
         this.infoTitLb.x = this.infoBg.x;
         this.infoTitLb.y = this.infoBg.y + 2;
         this.infoTitLb.autoSize = "center";
         this.infoTitLb.width = 145;
         addChild(this.infoTitLb);
         this.line = UIManager.getUISkin("split_line2");
         this.line.width = 130;
         this.line.x = 13;
         this.line.y = this.infoTitLb.y + 47;
         addChild(this.line);
         this.nextT = new Label(Globalization.getString("petRoom.8"),TextFormatLib.format_0xebce82_12px);
         this.nextT.x = 13;
         this.nextT.y = this.awardLb.y + 78;
         this.addBg = UIManager.getUISkin("cardExchangeBg");
         this.addBg.x = 12;
         this.addBg.y = this.nextT.y - 2;
         this.addBg.width = 80;
         addChild(this.addBg);
         addChild(this.nextT);
         this.nextValueL = new Label("",TextFormatLib.format_0xffb932_12px);
         this.nextValueL.x = this.curVauleL.x;
         this.nextValueL.y = this.nextT.y + 25;
         this.nextValueL.width = 130;
         this.nextValueL.textColor = 65280;
         this.nextValueL.autoSize = "center";
         this.nextValueL.wordWrap = true;
         this.nextValueL.multiline = true;
         addChild(this.nextValueL);
         this.line = UIManager.getUISkin("line");
         this.line.width = 130;
         this.line.x = 13;
         this.line.y = this.nextT.y + 145;
         addChild(this.line);
      }
      
      public function AddPropertyValue(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:String = XmlManager.petRoomXML.pet_illustrations.attribute("addNum");
         var _loc3_:Array = _loc2_.split("|");
         var _loc4_:String = Globalization.getString("petRoom.9");
         if(param1 < int(_loc3_[0]))
         {
            _loc8_ = int(_loc3_[0]) - param1;
            this.awardLb.htmlText = StringUtil.substitute(_loc4_,param1,_loc8_);
            _loc7_ = Globalization.getString("petRoom.10");
            this.curVauleL.text = _loc7_;
            _loc6_ = this.getProValueStr(0);
            this.nextValueL.htmlText = _loc6_;
         }
         else if(param1 == int(_loc3_[0]))
         {
            _loc8_ = int(_loc3_[1]) - param1;
            this.awardLb.htmlText = StringUtil.substitute(_loc4_,param1,_loc8_);
            _loc7_ = this.getProValueStr(0);
            this.curVauleL.htmlText = _loc7_;
            _loc6_ = this.getProValueStr(1);
            this.nextValueL.htmlText = _loc6_;
         }
         else if(param1 >= int(_loc3_[_loc3_.length - 1]))
         {
            _loc4_ = Globalization.getString("petRoom.11");
            this.awardLb.htmlText = StringUtil.substitute(_loc4_,param1);
            _loc7_ = this.getProValueStr(_loc3_.length - 1);
            this.curVauleL.htmlText = _loc7_;
            this.nextValueL.htmlText = Globalization.getString("petRoom.10");
         }
         else
         {
            _loc9_ = 1;
            while(_loc9_ < _loc3_.length)
            {
               _loc11_ = _loc9_ - 1;
               if(param1 < int(_loc3_[_loc9_]) && param1 > int(_loc3_[_loc11_]))
               {
                  _loc5_ = _loc11_;
                  break;
               }
               if(param1 == int(_loc3_[_loc9_]))
               {
                  _loc5_ = _loc9_;
                  break;
               }
               _loc9_++;
            }
            _loc8_ = int(_loc3_[_loc5_ + 1]) - param1;
            this.awardLb.htmlText = StringUtil.substitute(_loc4_,param1,_loc8_);
            _loc7_ = this.getProValueStr(_loc5_);
            this.curVauleL.htmlText = _loc7_;
            _loc6_ = this.getProValueStr(_loc5_ + 1);
            this.nextValueL.htmlText = _loc6_;
         }
      }
      
      private function getProValueStr(param1:int) : String
      {
         var n:int;
         var proId:String = null;
         var valuePro:int = 0;
         var curValueStr:String = null;
         var repSpaceStr:String = null;
         var clas:int = 0;
         var strr:String = null;
         var index:int = param1;
         var propertyStr:String = XmlManager.petRoomXML.pet_illustrations.attribute("addAffix");
         var propertyValueStr:String = XmlManager.petRoomXML.pet_illustrations.attribute("addAffixNum");
         var propertyValueArr:Array = propertyValueStr.split(",");
         var propertyArr:Array = propertyStr.split(",");
         var lastProArr:Array = [];
         var lastValueArr:Array = [];
         var proValueStr:String = "";
         var m:int = 1;
         var i:int = 0;
         while(i < propertyArr.length)
         {
            lastProArr.push(propertyArr[i].split("|"));
            lastValueArr.push(propertyValueArr[i].split("|"));
            i++;
         }
         n = 0;
         while(n < lastProArr[index].length)
         {
            proId = lastProArr[index][n];
            valuePro = int(lastValueArr[index][n]);
            curValueStr = XmlManager.affixConf.children().(@id == proId).attribute("print");
            repSpaceStr = curValueStr;
            clas = int(XmlManager.affixConf.children().(@id == proId).attribute("class"));
            if(clas == 0)
            {
               ;
            }
            else if(clas == 1)
            {
               valuePro /= 100;
            }
            else if(clas == 2)
            {
               valuePro /= 10000;
            }
            else
            {
               ;
            }
            strr = repSpaceStr.replace("{s}",valuePro);
            proValueStr += strr + "\n";
            n++;
         }
         return proValueStr;
      }
   }
}

