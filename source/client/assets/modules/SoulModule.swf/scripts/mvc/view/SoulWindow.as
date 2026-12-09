package mvc.view
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import flash.utils.*;
   import game.data.*;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModulePart;
   import mmo.*;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.grainEffect.GrainMove;
   import mmo.ui.control.label.Label;
   import mvc.mediators.SoulMediator;
   import mvc.proxys.Soul;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SoulWindow extends ModulePart
   {
      
      public static const NAME:String = "SoulWindow";
      
      public static const BLUEFIRE:String = "BlueFire0";
      
      public static const PURPLEFIRE:String = "PurpleFire0";
      
      public static const GREENFIRE:String = "GreenFire0";
      
      public var maxGrowBtn:Button;
      
      public var goldGrowBtn:Button;
      
      public var bellyGrowBtn:Button;
      
      public var convertBtn:Button;
      
      public var bellyGenerateBtn:Button;
      
      public var soulGenerateBtn:Button;
      
      public var goldGenerateBtn:Button;
      
      public var receiveBtn:Button;
      
      public var closeBtn:Button;
      
      public var reincarnationBtn:Button;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var soulInfoBtn:Button;
      
      public var blueEffect_MC:MovieClip;
      
      public var purpleEffect_MC:MovieClip;
      
      public var GreenEffect_MC:MovieClip;
      
      private var blueTxt:Label;
      
      private var purpleTxt:Label;
      
      private var greenTxt:Label;
      
      private var btnListPane:UISkin;
      
      private var maxTxt:Label;
      
      private var goldTxt:Label;
      
      private var bellyTxt:Label;
      
      public var generateBellyTxt:Label;
      
      public var generateGoldTxt:Label;
      
      private var bellyIcon2:UISkin;
      
      private var goldIcon2:UISkin;
      
      private var text1BG:UISkin;
      
      private var text2BG:UISkin;
      
      private var goldicon:UISkin;
      
      private var maxicon:UISkin;
      
      private var bellyicon:UISkin;
      
      private var soulPositionList:Array;
      
      private var handEffect:MovieClip;
      
      private var blueConversion:MovieClip;
      
      private var soulList:Array;
      
      private var setIntervalNum:Number;
      
      private var bgMC:MovieClip;
      
      private var bottomSK:UISkin;
      
      public var formatBtn:Button;
      
      public var partnerBtn:Button;
      
      public var gradeBtn:Button;
      
      private var txtBG3:UISkin;
      
      private var blue_MC:MovieClip;
      
      private var purple_MC:MovieClip;
      
      private var green_MC:MovieClip;
      
      private var txtList:Array;
      
      private var index:int = 0;
      
      private var newSoulList:Array;
      
      private var isGrow:Boolean = false;
      
      private var _va_soul:Array;
      
      private var playFlag:int;
      
      private var tipsStri:String = "";
      
      public function SoulWindow()
      {
         var txtBG1:UISkin;
         var txtBG2:UISkin;
         var titleSK:UISkin;
         var vipLevel:int;
         var xmlList:XMLList;
         var level:int;
         var openVipLevel:int = 0;
         var openLevel:int = 0;
         var i:int = 0;
         var len:int = 0;
         var lab:Label = null;
         this.soulPositionList = [[-206,288],[-293,168],[-256,6],[-151,-106],[-42,-152],[82,-154],[199,-100],[297,-5],[332,168],[233,284]];
         super();
         this.isLive = false;
         this.bgMC = AssetManager.getMc("BJImage");
         this.bgMC.x = Core.stgW / 2;
         this.bgMC.y = Core.stgH - 330;
         this.addChild(this.bgMC);
         txtBG1 = UIManager.getUISkin("text_bg_14");
         txtBG1.x = 55;
         txtBG1.y = 80;
         this.addChild(txtBG1);
         txtBG2 = UIManager.getUISkin("text_bg_14");
         txtBG2.x = 55;
         txtBG2.y = 148;
         this.addChild(txtBG2);
         this.txtBG3 = UIManager.getUISkin("text_bg_14");
         this.txtBG3.x = 55;
         this.txtBG3.y = 208;
         this.txtBG3.visible = false;
         this.addChild(this.txtBG3);
         titleSK = UIManager.getUISkin("title_Soul");
         titleSK.x = 40;
         titleSK.y = 20;
         this.addChild(titleSK);
         this.gradeBtn = new Button(Globalization.getString("expeditionWorld.84"),null,80,UIManager.getMultiUISkin("button_big"));
         this.gradeBtn.x = 260;
         this.gradeBtn.y = 10;
         this.gradeBtn.visible = false;
         this.addChild(this.gradeBtn);
         this.btnListPane = UIManager.getUISkin("soul_bg_1");
         this.btnListPane.x = Core.stgW - 170;
         this.btnListPane.y = 110;
         this.addChild(this.btnListPane);
         this.maxicon = UIManager.getUISkin("soul_gold_light");
         this.maxicon.x = Core.stgW - 125;
         this.maxicon.y = 225;
         this.addChild(this.maxicon);
         this.maxTxt = new Label("",TextFormatLib.format_0xFFED89_14px_bold,[FilterLib.glow_0x272727]);
         this.maxTxt.x = Core.stgW - 100;
         this.maxTxt.y = 225;
         this.addChild(this.maxTxt);
         this.goldicon = UIManager.getUISkin("soul_gold_light");
         this.goldicon.x = Core.stgW - 125;
         this.goldicon.y = 385;
         this.addChild(this.goldicon);
         this.goldTxt = new Label("",TextFormatLib.format_0xFFED89_14px_bold,[FilterLib.glow_0x272727]);
         this.goldTxt.x = Core.stgW - 100;
         this.goldTxt.y = 385;
         this.addChild(this.goldTxt);
         this.bellyicon = UIManager.getUISkin("soul_belly_light");
         this.bellyicon.x = Core.stgW - 130;
         this.bellyicon.y = 540;
         this.addChild(this.bellyicon);
         this.bellyTxt = new Label("",TextFormatLib.format_0xFFED89_14px_bold,[FilterLib.glow_0x272727]);
         this.bellyTxt.x = Core.stgW - 110;
         this.bellyTxt.y = 540;
         this.addChild(this.bellyTxt);
         this.bottomSK = UIManager.getUISkin("soul_bg_2");
         this.bottomSK.x = (Core.stgW - this.bottomSK.width) / 2;
         this.bottomSK.y = Core.stgH - 80;
         this.addChild(this.bottomSK);
         this.maxGrowBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_MaxGrow"));
         this.maxGrowBtn.x = Core.stgW - 150;
         this.maxGrowBtn.y = 140;
         this.maxGrowBtn.setToolTip(ResourceManager.getInstance().getString("Globalization","SoulW.14"));
         this.addChild(this.maxGrowBtn);
         this.goldGrowBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_GoldGrow"));
         this.goldGrowBtn.x = Core.stgW - 150;
         this.goldGrowBtn.y = 300;
         this.goldGrowBtn.setToolTip(ResourceManager.getInstance().getString("Globalization","SoulW.17"));
         this.addChild(this.goldGrowBtn);
         this.bellyGrowBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_BellyGrow"));
         this.bellyGrowBtn.x = Core.stgW - 150;
         this.bellyGrowBtn.y = 460;
         this.bellyGrowBtn.setToolTip(ResourceManager.getInstance().getString("Globalization","SoulW.20"));
         this.addChild(this.bellyGrowBtn);
         this.convertBtn = new Button(Globalization.getString("GatherWordTxt.5"),null,80,UIManager.getMultiUISkin("button_big"));
         this.convertBtn.x = 72;
         this.convertBtn.y = 206;
         this.addChild(this.convertBtn);
         this.receiveBtn = new Button(ResourceManager.getInstance().getString("Globalization","SoulW.23"),null,80,UIManager.getMultiUISkin("button_big"));
         this.receiveBtn.x = (Core.stgW - this.receiveBtn.width) / 2;
         this.receiveBtn.y = Core.stgH - 65;
         this.receiveBtn.visible = false;
         this.addChild(this.receiveBtn);
         this.goldGenerateBtn = new Button(ResourceManager.getInstance().getString("Globalization","SoulW.25"),null,80,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.goldGenerateBtn.x = Core.stgW / 2 + 75;
         this.goldGenerateBtn.y = Core.stgH - 65;
         this.addChild(this.goldGenerateBtn);
         this.bellyGenerateBtn = new Button(ResourceManager.getInstance().getString("Globalization","SoulW.27"),null,80,UIManager.getMultiUISkin("button_big"));
         this.bellyGenerateBtn.x = (Core.stgW - this.receiveBtn.width) / 2;
         this.bellyGenerateBtn.y = Core.stgH - 65;
         this.bellyGenerateBtn.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHandler);
         this.bellyGenerateBtn.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHandler);
         this.addChild(this.bellyGenerateBtn);
         this.soulGenerateBtn = new Button(Globalization.getString("SoulW.110"),null,80,UIManager.getMultiUISkin("button_big"));
         this.soulGenerateBtn.x = Core.stgW / 2 - 153;
         this.soulGenerateBtn.y = Core.stgH - 65;
         this.soulGenerateBtn.setToolTip(Globalization.getString("SoulW.89"));
         this.addChild(this.soulGenerateBtn);
         vipLevel = int(MainData.getInstance().userData.vip);
         xmlList = XmlManager.getXml("vip").children();
         level = int(MainData.getInstance().groupData.roleModle.level);
         i = 0;
         while(i < xmlList.length())
         {
            if(String(xmlList[i].@fastSoul).split("|")[0] == 1)
            {
               openVipLevel = i;
               openLevel = int(String(xmlList[i].@fastSoul).split("|")[1]);
               break;
            }
            i++;
         }
         if(vipLevel >= openVipLevel || level >= openLevel)
         {
            this.soulGenerateBtn.setToolTip(Globalization.getString("SoulW.89"));
         }
         else
         {
            this.soulGenerateBtn.setToolTip(StringUtil.substitute(Globalization.getString("SoulW.106"),openVipLevel,openLevel));
         }
         this.text1BG = UIManager.getUISkin("text_bg_11");
         this.text1BG.x = Core.stgW / 2 - 40;
         this.text1BG.y = Core.stgH - 35;
         this.text1BG.width = 80;
         this.addChild(this.text1BG);
         this.text2BG = UIManager.getUISkin("text_bg_11");
         this.text2BG.x = Core.stgW / 2 + 75;
         this.text2BG.y = Core.stgH - 35;
         this.text2BG.width = 80;
         this.addChild(this.text2BG);
         this.bellyIcon2 = UIManager.getUISkin("soul_belly");
         this.bellyIcon2.x = (Core.stgW - this.receiveBtn.width) / 2;
         this.bellyIcon2.y = Core.stgH - 32;
         this.addChild(this.bellyIcon2);
         this.goldIcon2 = UIManager.getUISkin("soul_gold");
         this.goldIcon2.x = Core.stgW / 2 + 75;
         this.goldIcon2.y = Core.stgH - 32;
         this.addChild(this.goldIcon2);
         this.generateBellyTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.generateBellyTxt.x = (Core.stgW - this.receiveBtn.width) / 2 + 20;
         this.generateBellyTxt.y = Core.stgH - 34;
         this.addChild(this.generateBellyTxt);
         this.generateGoldTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.generateGoldTxt.x = Core.stgW / 2 + 95;
         this.generateGoldTxt.y = Core.stgH - 34;
         this.addChild(this.generateGoldTxt);
         this.reincarnationBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_Convert_button"));
         this.reincarnationBtn.x = Core.stgW - 200;
         this.reincarnationBtn.y = 14;
         this.addChild(this.reincarnationBtn);
         this.soulInfoBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_Help_button"));
         this.soulInfoBtn.x = Core.stgW - 130;
         this.soulInfoBtn.y = 16;
         this.addChild(this.soulInfoBtn);
         this.closeBtn = new Button("",null,120,UIManager.getMultiUISkin("btn_return"));
         this.closeBtn.x = Core.stgW - 65;
         this.closeBtn.y = 15;
         this.addChild(this.closeBtn);
         this.formatBtn = new Button("",null,120,UIManager.getMultiUISkin("btn_Format"));
         this.formatBtn.x = Core.stgW - 255;
         this.formatBtn.y = 15;
         this.addChild(this.formatBtn);
         this.partnerBtn = new Button("",null,120,UIManager.getMultiUISkin("partner2"));
         this.partnerBtn.x = Core.stgW - 320;
         this.partnerBtn.y = 19;
         this.addChild(this.partnerBtn);
         this.blueTxt = new Label("",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.blueTxt.x = 85;
         this.blueTxt.y = 80;
         this.addChild(this.blueTxt);
         this.purpleTxt = new Label("",TextFormatLib.format_0xFDE0FF_24px,[FilterLib.glow_0xE000A9]);
         this.purpleTxt.x = 85;
         this.purpleTxt.y = 148;
         this.addChild(this.purpleTxt);
         this.greenTxt = new Label("",TextFormatLib.format_0xe2ffcd_24px,[FilterLib.glow_0x0cb80c]);
         this.greenTxt.x = 85;
         this.greenTxt.y = 208;
         this.addChild(this.greenTxt);
         this.maxTxt.text = XmlManager.juhunXML.juhun.(@id == 3).@gold;
         this.goldTxt.text = XmlManager.juhunXML.juhun.(@id == 2).@gold;
         this.bellyTxt.text = XmlManager.juhunXML.juhun.(@id == 1).@belly;
         this.txtList = [];
         len = int(this.soulPositionList.length);
         i = 0;
         while(i < len)
         {
            lab = new Label("",TextFormatLib.format_0xE0FFFE_16px,[FilterLib.glow_0x00A8FF]);
            lab.x = this.soulPositionList[i][0] - 10 + Core.stgW / 2;
            lab.y = this.soulPositionList[i][1] + 5 + Core.stgH - 330;
            this.addChild(lab);
            lab.visible = false;
            this.txtList[i] = lab;
            i += 1;
         }
         AppFacade.instance.registerMediator(new SoulMediator(this));
      }
      
      private function createMC(param1:String, param2:Number, param3:Number, param4:Boolean, param5:Function = null) : MovieClip
      {
         var _loc6_:MovieClip = AssetManager.getMc(param1);
         _loc6_.x = param2;
         _loc6_.y = param3;
         param4 || _loc6_.stop();
         _loc6_.visible = param4;
         param5 && _loc6_.addFrameScript(_loc6_.totalFrames - 1,param5);
         this.addChild(_loc6_);
         return _loc6_;
      }
      
      private function createAllMC() : void
      {
         this.blue_MC = this.createMC("Blue_MC",42,99,true);
         this.purple_MC = this.createMC("Purple_MC",42,165,true);
         this.green_MC = this.createMC("Green_MC",42,225,true);
         this.blueConversion = this.createMC("BlueConversion",-164 + Core.stgW / 2,94.05 + Core.stgH - 330,false);
         this.handEffect = this.createMC("HandEffect",-164 + Core.stgW / 2,94.05 + Core.stgH - 330,false,this.handEffectCompleteHandler);
         this.blueEffect_MC = this.createMC("BlueReceive_MC",42,99,false,this.blueEffectCompleteHandler);
         this.purpleEffect_MC = this.createMC("BlueReceive_MC",42,165,false,this.purpleEffectCompleteHandler);
         this.GreenEffect_MC = this.createMC("GreenReceive_MC",42,225,false,this.greenEffectCompleteHandler);
      }
      
      private function greenEffectCompleteHandler() : void
      {
         this.GreenEffect_MC.stop();
         this.GreenEffect_MC.visible = false;
      }
      
      private function blueEffectCompleteHandler() : void
      {
         this.blueEffect_MC.stop();
         this.blueEffect_MC.visible = false;
      }
      
      private function purpleEffectCompleteHandler() : void
      {
         this.purpleEffect_MC.stop();
         this.purpleEffect_MC.visible = false;
      }
      
      private function handEffectCompleteHandler() : void
      {
         this.handEffect.stop();
         this.handEffect.visible = false;
         this.blueConversion.visible = true;
         this.blueConversion.gotoAndPlay(1);
         clearInterval(this.setIntervalNum);
         this.index = 0;
         this.setIntervalNum = setInterval(this.showSoul,3);
      }
      
      private function hideAllMC() : void
      {
         this.clearMC(this.blueConversion);
         this.clearMC(this.handEffect);
         this.clearMC(this.blueEffect_MC);
         this.clearMC(this.purpleEffect_MC);
         this.clearMC(this.GreenEffect_MC);
         this.clearMC(this.blue_MC);
         this.clearMC(this.purple_MC);
      }
      
      private function clearMC(param1:MovieClip) : void
      {
         param1 && param1.stop();
         param1 && param1.parent && param1.parent.removeChild(param1);
         param1 = null;
      }
      
      private function onRollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = this.localToGlobal(new Point(this.bellyGenerateBtn.x + 30,this.bellyGenerateBtn.y));
         var _loc3_:Object = {};
         _loc3_.count = this.tipsStri;
         _loc3_.info = Globalization.getString("SoulW.86");
         SoulTips.ins.show(_loc3_,_loc2_.x,_loc2_.y);
      }
      
      private function onRollOutHandler(param1:MouseEvent) : void
      {
         SoulTips.ins.hide();
      }
      
      private function showSoul() : void
      {
         if(this.index >= this.soulList.length)
         {
            this.blueConversion.visible = false;
            this.blueConversion.stop();
            clearInterval(this.setIntervalNum);
            return;
         }
         if(this.txtList[this.index].text == "-1")
         {
            this.index += 1;
            this.playEnd();
            return;
         }
         var _loc1_:MovieClip = this.soulList[this.index] as MovieClip;
         var _loc2_:Label = this.txtList[this.index] as Label;
         if(this.isGrow)
         {
            setTimeout(this.showLightEffect,5,_loc1_,_loc2_,this.newSoulList[this.index] as MovieClip,this._va_soul[this.index].num);
            this.soulList[this.index] = this.newSoulList[this.index];
         }
         else
         {
            setTimeout(this.showLightEffect,5,_loc1_,_loc2_);
         }
         this.index += 1;
      }
      
      private function showLightEffect(param1:MovieClip, param2:Label, param3:MovieClip = null, param4:int = 0) : void
      {
         var gm:GrainMove = null;
         var deleteLightEffect:Function = null;
         var mc:MovieClip = param1;
         var lab:Label = param2;
         var newMC:MovieClip = param3;
         var lvl:int = param4;
         deleteLightEffect = function():void
         {
            var explpdeComplete:Function = null;
            var addSoul:Function = null;
            var explodeComplete:Function = null;
            var ex:MovieClip = null;
            explpdeComplete = function():void
            {
               newMC.stop();
               newMC && newMC.parent && newMC.parent.removeChild(newMC);
               newMC = null;
            };
            addSoul = function():void
            {
               mc.alpha = 0;
               mc.visible = true;
               mc.gotoAndPlay(1);
               lab.alpha = 0;
               lab.visible = true;
               TweenLite.to(lab,0.2,{"alpha":1});
               TweenLite.to(mc,0.2,{"alpha":1});
            };
            explodeComplete = function():void
            {
               ex.visible = false;
               ex.stop();
               removeChild(ex);
               ex = null;
               playEnd();
            };
            if(!isGrow)
            {
               if(mc.name.indexOf(BLUEFIRE) >= 0)
               {
                  ex = AssetManager.getMc("BlueExplpde");
               }
               else if(mc.name.indexOf(GREENFIRE) >= 0)
               {
                  ex = AssetManager.getMc("GreeenExplode");
               }
               else
               {
                  ex = AssetManager.getMc("PurpleExplode");
               }
               ex.x = mc.x;
               ex.y = mc.y;
               ex.addFrameScript(ex.totalFrames - 6,addSoul,ex.totalFrames - 1,explodeComplete);
               addChild(ex);
            }
            else
            {
               if(lab.text == "-1")
               {
                  newMC.stop();
                  newMC && newMC.parent && newMC.parent.removeChild(newMC);
                  newMC = null;
                  playEnd();
                  return;
               }
               if(lvl == -1)
               {
                  newMC.gotoAndPlay(1);
                  newMC.visible = true;
                  newMC.addFrameScript(newMC.totalFrames - 1,explpdeComplete);
                  lab.visible = false;
               }
               else if(lab.text != "-1")
               {
                  newMC.visible = true;
                  newMC.gotoAndPlay(1);
               }
               playEnd();
               lab.text = "" + lvl;
               mc.parent && mc.parent.removeChild(mc);
            }
            gm.removeEventListener(GrainMove.PLAY_COMPLETE,deleteLightEffect);
         };
         gm = new GrainMove(0,"FlyEffect",1);
         if(mc == null)
         {
            return;
         }
         gm.setGrain(new Point(this.blueConversion.x,this.blueConversion.y),new Point(mc.x,mc.y),5,20,2,0,0,15);
         gm.addEventListener(GrainMove.PLAY_COMPLETE,deleteLightEffect);
      }
      
      public function setGrowValues(param1:Array) : void
      {
         var _loc3_:String = null;
         var _loc5_:MovieClip = null;
         this.playFlag = 0;
         this.playStar();
         this._va_soul = param1;
         this.isGrow = true;
         var _loc2_:int = int(param1.length);
         this.newSoulList = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(param1[_loc4_].type == "blue")
            {
               _loc3_ = BLUEFIRE;
            }
            else if(param1[_loc4_].type == "purple")
            {
               _loc3_ = PURPLEFIRE;
            }
            else
            {
               _loc3_ = GREENFIRE;
            }
            if(param1[_loc4_].num >= 1 && param1[_loc4_].num <= 5)
            {
               _loc3_ += 1;
            }
            else if(param1[_loc4_].num >= 6 && param1[_loc4_].num <= 10)
            {
               _loc3_ += 2;
            }
            else if(param1[_loc4_].num >= 10 && param1[_loc4_].num <= 15)
            {
               _loc3_ += 3;
            }
            else if(param1[_loc4_].num >= 16 && param1[_loc4_].num <= 19)
            {
               _loc3_ += 4;
            }
            else if(param1[_loc4_].num == 20)
            {
               _loc3_ += 5;
            }
            else if(param1[_loc4_].num == -1)
            {
               _loc3_ += 6;
            }
            _loc5_ = AssetManager.getMc(_loc3_);
            _loc5_.name = _loc3_;
            _loc5_.x = this.soulPositionList[_loc4_][0] + Core.stgW / 2;
            _loc5_.y = this.soulPositionList[_loc4_][1] + Core.stgH - 330;
            _loc5_.alpha = 1;
            this.addChild(_loc5_);
            _loc5_.visible = false;
            _loc5_.stop();
            this.newSoulList[_loc4_] = _loc5_;
            _loc4_ += 1;
         }
         this.handEffect.visible = true;
         this.handEffect.gotoAndPlay(1);
         this.setSoulState(param1);
      }
      
      private function setSoulState(param1:Array) : void
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            if(param1[_loc5_].num != -1)
            {
               _loc3_ = true;
            }
            if((param1[_loc5_].num == 20 || param1[_loc5_].num == -1) && !_loc4_)
            {
               _loc4_ = false;
            }
            else
            {
               _loc4_ = true;
            }
            _loc5_ += 1;
         }
         if(!_loc3_)
         {
            this.receiveBtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            return;
         }
         if(!_loc4_)
         {
            this.setGrowEnabled(false);
         }
         else
         {
            this.setGrowEnabled(true);
         }
      }
      
      private function setGrowEnabled(param1:Boolean) : void
      {
         this.maxGrowBtn.enabled = param1;
         this.goldGrowBtn.enabled = param1;
         this.bellyGrowBtn.enabled = param1;
      }
      
      private function setGenerate(param1:Boolean) : void
      {
         this.receiveBtn.visible = param1;
         this.bellyGenerateBtn.visible = !param1;
         this.soulGenerateBtn.visible = !param1;
         this.goldGenerateBtn.visible = !param1;
         this.generateGoldTxt.visible = !param1;
         this.generateBellyTxt.visible = !param1;
         this.goldIcon2.visible = !param1;
         this.bellyIcon2.visible = !param1;
         this.text2BG.visible = !param1;
         this.text1BG.visible = !param1;
         this.maxGrowBtn.visible = param1;
         this.goldGrowBtn.visible = param1;
         this.bellyGrowBtn.visible = param1;
         this.bellyicon.visible = param1;
         this.goldicon.visible = param1;
         this.maxicon.visible = param1;
         this.maxTxt.visible = param1;
         this.goldTxt.visible = param1;
         this.bellyTxt.visible = param1;
         this.btnListPane.visible = param1;
      }
      
      public function setGenerateValues(param1:Array) : void
      {
         var _loc3_:String = null;
         var _loc5_:MovieClip = null;
         this.playFlag = 0;
         this.setGenerate(true);
         this.isGrow = false;
         var _loc2_:int = int(param1.length);
         this.playStar();
         this.soulList = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(param1[_loc4_].type == "blue")
            {
               _loc3_ = BLUEFIRE;
            }
            else if(param1[_loc4_].type == "green")
            {
               _loc3_ = GREENFIRE;
            }
            else
            {
               _loc3_ = PURPLEFIRE;
            }
            if(param1[_loc4_].num >= 1 && param1[_loc4_].num <= 5)
            {
               _loc3_ += 1;
            }
            else if(param1[_loc4_].num >= 6 && param1[_loc4_].num <= 10)
            {
               _loc3_ += 2;
            }
            else if(param1[_loc4_].num >= 10 && param1[_loc4_].num <= 15)
            {
               _loc3_ += 3;
            }
            else if(param1[_loc4_].num >= 16 && param1[_loc4_].num <= 19)
            {
               _loc3_ += 4;
            }
            else if(param1[_loc4_].num == 20)
            {
               _loc3_ += 5;
            }
            else if(param1[_loc4_].num == -1)
            {
               _loc3_ += 6;
            }
            (this.txtList[_loc4_] as Label).text = "" + param1[_loc4_].num;
            _loc5_ = AssetManager.getMc(_loc3_);
            _loc5_.name = _loc3_;
            _loc5_.x = this.soulPositionList[_loc4_][0] + Core.stgW / 2;
            _loc5_.y = this.soulPositionList[_loc4_][1] + Core.stgH - 330;
            _loc5_.alpha = 0;
            this.addChild(_loc5_);
            _loc5_.visible = false;
            _loc5_.stop();
            this.soulList[_loc4_] = _loc5_;
            _loc4_ += 1;
         }
         this.handEffect.visible = true;
         this.handEffect.gotoAndPlay(1);
         this.setSoulState(param1);
      }
      
      public function setInfoValues(param1:Array = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         if(Boolean(param1) && param1.length == 10)
         {
            this.isGrow = false;
            _loc2_ = int(param1.length);
            this.soulList = [];
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               if(param1[_loc4_].type == "blue")
               {
                  _loc3_ = BLUEFIRE;
               }
               else if(param1[_loc4_].type == "purple")
               {
                  _loc3_ = PURPLEFIRE;
               }
               else
               {
                  _loc3_ = GREENFIRE;
               }
               if(param1[_loc4_].num >= 1 && param1[_loc4_].num <= 5)
               {
                  _loc3_ += 1;
               }
               else if(param1[_loc4_].num >= 6 && param1[_loc4_].num <= 10)
               {
                  _loc3_ += 2;
               }
               else if(param1[_loc4_].num >= 10 && param1[_loc4_].num <= 15)
               {
                  _loc3_ += 3;
               }
               else if(param1[_loc4_].num >= 16 && param1[_loc4_].num <= 19)
               {
                  _loc3_ += 4;
               }
               else if(param1[_loc4_].num == 20)
               {
                  _loc3_ += 5;
               }
               else if(param1[_loc4_].num == -1)
               {
                  _loc3_ += 6;
               }
               if(param1[_loc4_].num == -1)
               {
                  (this.txtList[_loc4_] as Label).text = "-1";
                  this.soulList[_loc4_] = null;
               }
               else
               {
                  (this.txtList[_loc4_] as Label).text = "" + param1[_loc4_].num;
                  (this.txtList[_loc4_] as Label).visible = true;
                  _loc5_ = AssetManager.getMc(_loc3_);
                  _loc5_.name = _loc3_;
                  _loc5_.x = this.soulPositionList[_loc4_][0] + Core.stgW / 2;
                  _loc5_.y = this.soulPositionList[_loc4_][1] + Core.stgH - 330;
                  this.addChild(_loc5_);
                  this.soulList[_loc4_] = _loc5_;
               }
               _loc4_ += 1;
            }
            this.setGenerate(true);
            this.setSoulState(param1);
         }
         else
         {
            this.setGenerate(false);
         }
      }
      
      public function ReceiveResult() : void
      {
         var _loc4_:MovieClip = null;
         var _loc5_:MovieClip = null;
         var _loc6_:MovieClip = null;
         this.playStar();
         this.playFlag = 0;
         var _loc1_:int = int(this.soulList.length);
         var _loc2_:Number = 0.3;
         var _loc3_:int = 0;
         for(; _loc3_ < _loc1_; _loc3_ += 1)
         {
            if(this.txtList[_loc3_].text != "-1")
            {
               _loc4_ = this.soulList[_loc3_] as MovieClip;
               if((Boolean(_loc4_)) && _loc4_.name.indexOf(BLUEFIRE) != -1)
               {
                  _loc5_ = AssetManager.getMc("BlueConversion");
                  _loc6_ = this.blueEffect_MC;
               }
               else if(Boolean(_loc4_) && _loc4_.name.indexOf(PURPLEFIRE) != -1)
               {
                  _loc5_ = AssetManager.getMc("PurpleConversion");
                  _loc6_ = this.purpleEffect_MC;
               }
               else if(Boolean(_loc4_) && _loc4_.name.indexOf(GREENFIRE) != -1)
               {
                  _loc5_ = AssetManager.getMc("GreenConversion");
                  _loc6_ = this.GreenEffect_MC;
               }
               if(_loc5_ == null)
               {
                  continue;
               }
               this.playReceiveSoulEffect(_loc5_,_loc4_.x,_loc4_.y,_loc6_,_loc2_);
            }
            else
            {
               this.playEnd();
            }
            _loc2_ += 0.1;
            this.txtList[_loc3_].text = "";
            (this.txtList[_loc3_] as Label).visible = false;
            _loc4_ && _loc4_.parent && _loc4_.parent.removeChild(_loc4_);
         }
      }
      
      private function playReceiveSoulEffect(param1:MovieClip, param2:Number, param3:Number, param4:MovieClip, param5:Number = 0.3) : void
      {
         param1.x = param2;
         param1.y = param3;
         param1.scaleX = 0.5;
         param1.scaleY = 0.5;
         addChild(param1);
         TweenLite.to(param1,param5,{
            "x":param4.x,
            "y":param4.y,
            "onComplete":this.effComplete,
            "onCompleteParams":[param1,param4]
         });
      }
      
      private function effComplete(param1:MovieClip, param2:MovieClip) : void
      {
         param2.visible = true;
         param2.gotoAndPlay(1);
         param1.stop();
         param1.parent && param1.parent.removeChild(param1);
         param1 = null;
         this.playEnd();
      }
      
      public function setGenerateInfo(param1:Soul) : void
      {
         var vipCount:int = 0;
         var currentMax:int = 0;
         var count:int = 0;
         var max:int = 0;
         var soul:Soul = param1;
         vipCount = int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip).@freezaohun);
         if(MainData.getInstance().groupData.roleModle.level >= 70)
         {
            count = Math.floor((MainData.getInstance().groupData.roleModle.level - 70) / 5) + 5;
            count = count > 12 ? 12 : count;
            count += soul.belly_accum;
            max = int(XmlManager.getXml("top_limit").children().(@id == Config.TOPLIMIT_SOUL).@topLimit);
            this.tipsStri = ResourceManager.getInstance().getString("Globalization","SoulW.77",[count - soul.belly_num,max]);
            MainData.getInstance().exitTipsData.soulCount = count - soul.belly_num;
         }
         currentMax = 0;
         this.generateBellyTxt.text = "" + soul.belly_cfg;
         if(soul.vip_gold_num < vipCount)
         {
            this.generateGoldTxt.text = "0";
            this.goldGenerateBtn.setToolTip(ResourceManager.getInstance().getString("Globalization","SoulW.80",[vipCount - soul.vip_gold_num]));
         }
         else
         {
            this.goldGenerateBtn.setToolTip(ResourceManager.getInstance().getString("Globalization","SoulW.88"));
            this.generateGoldTxt.text = "" + (soul.gold_num + 1) * 5;
         }
      }
      
      public function resize() : void
      {
         var _loc3_:Label = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:MovieClip = null;
         this.bgMC.x = Core.stgW / 2;
         this.bgMC.y = Core.stgH - 330;
         this.btnListPane.x = Core.stgW - 170;
         this.btnListPane.y = 110;
         this.maxicon.x = Core.stgW - 125;
         this.maxicon.y = 225;
         this.maxTxt.x = Core.stgW - 100;
         this.maxTxt.y = 225;
         this.goldicon.x = Core.stgW - 125;
         this.goldicon.y = 385;
         this.goldTxt.x = Core.stgW - 100;
         this.goldTxt.y = 385;
         this.bellyicon.x = Core.stgW - 130;
         this.bellyicon.y = 540;
         this.bellyTxt.x = Core.stgW - 100;
         this.bellyTxt.y = 540;
         this.bottomSK.x = (Core.stgW - this.bottomSK.width) / 2;
         this.bottomSK.y = Core.stgH - 80;
         this.maxGrowBtn.x = Core.stgW - 150;
         this.maxGrowBtn.y = 140;
         this.goldGrowBtn.x = Core.stgW - 150;
         this.goldGrowBtn.y = 300;
         this.bellyGrowBtn.x = Core.stgW - 150;
         this.bellyGrowBtn.y = 460;
         this.receiveBtn.x = (Core.stgW - this.receiveBtn.width) / 2;
         this.receiveBtn.y = Core.stgH - 65;
         this.goldGenerateBtn.x = Core.stgW / 2 + 25;
         this.goldGenerateBtn.y = Core.stgH - 65;
         this.bellyGenerateBtn.x = Core.stgW / 2 - 95;
         this.bellyGenerateBtn.y = Core.stgH - 65;
         this.soulGenerateBtn.x = Core.stgW / 2 - 215;
         this.soulGenerateBtn.y = Core.stgH - 65;
         this.text1BG.x = Core.stgW / 2 - 95;
         this.text1BG.y = Core.stgH - 35;
         this.text2BG.x = Core.stgW / 2 + 25;
         this.text2BG.y = Core.stgH - 35;
         this.bellyIcon2.x = Core.stgW / 2 - 92;
         this.bellyIcon2.y = Core.stgH - 32;
         this.goldIcon2.x = Core.stgW / 2 + 28;
         this.goldIcon2.y = Core.stgH - 32;
         this.generateBellyTxt.x = Core.stgW / 2 - 72;
         this.generateBellyTxt.y = Core.stgH - 34;
         this.generateGoldTxt.x = Core.stgW / 2 + 48;
         this.generateGoldTxt.y = Core.stgH - 34;
         this.reincarnationBtn.x = Core.stgW - 200;
         this.reincarnationBtn.y = 14;
         this.soulInfoBtn.x = Core.stgW - 130;
         this.soulInfoBtn.y = 15;
         this.closeBtn.x = Core.stgW - 65;
         this.closeBtn.y = 15;
         this.formatBtn.x = Core.stgW - 255;
         this.formatBtn.y = 15;
         this.partnerBtn.x = Core.stgW - 320;
         this.partnerBtn.y = 19;
         this.blueConversion.x = -164 + Core.stgW / 2;
         this.blueConversion.y = 94.05 + Core.stgH - 330;
         this.handEffect.x = -164 + Core.stgW / 2;
         this.handEffect.y = 94.05 + Core.stgH - 330;
         var _loc1_:int = int(this.txtList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.txtList[_loc2_] as Label;
            _loc3_.x = this.soulPositionList[_loc2_][0] - 10 + Core.stgW / 2;
            _loc3_.y = this.soulPositionList[_loc2_][1] + 5 + Core.stgH - 330;
            _loc2_ += 1;
         }
         if(this.soulList != null)
         {
            _loc4_ = int(this.soulList.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = this.soulList[_loc5_] as MovieClip;
               _loc6_.x = this.soulPositionList[_loc5_][0] + Core.stgW / 2;
               _loc6_.y = this.soulPositionList[_loc5_][1] + Core.stgH - 330;
               _loc5_ += 1;
            }
         }
      }
      
      private function playStar() : void
      {
         this.mouseEnabled = false;
         this.mouseChildren = false;
      }
      
      private function playEnd() : void
      {
         this.playFlag += 1;
         if(this.playFlag == this.soulList.length)
         {
            this.mouseEnabled = true;
            this.mouseChildren = true;
         }
      }
      
      public function setSoulCount(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(int(this.blueTxt.text) != 0 && int(this.blueTxt.text) != param1)
         {
            if(param1 - int(this.blueTxt.text) > 0)
            {
               _loc4_ = ResourceManager.getInstance().getString("Globalization","SoulW.84",[param1 - int(this.blueTxt.text)]);
            }
            else
            {
               _loc4_ = ResourceManager.getInstance().getString("Globalization","SoulW.85",[int(this.blueTxt.text) - param1]);
            }
            this.textPlay(_loc4_,TextFormatLib.format_0xE0FFFE_16px,new Point(170,88));
         }
         if(int(this.purpleTxt.text) != 0 && int(this.purpleTxt.text) != param2)
         {
            if(param2 - int(this.purpleTxt.text) > 0)
            {
               _loc5_ = ResourceManager.getInstance().getString("Globalization","SoulW.84",[param2 - int(this.purpleTxt.text)]);
            }
            else
            {
               _loc5_ = ResourceManager.getInstance().getString("Globalization","SoulW.85",[int(this.purpleTxt.text) - param2]);
            }
            this.textPlay(_loc5_,TextFormatLib.format_0xFDE0FF_16px,new Point(170,155));
         }
         if(int(this.greenTxt.text) != 0 && int(this.greenTxt.text) != param3)
         {
            if(param3 - int(this.greenTxt.text) > 0)
            {
               _loc5_ = ResourceManager.getInstance().getString("Globalization","SoulW.84",[param3 - int(this.greenTxt.text)]);
            }
            else
            {
               _loc5_ = ResourceManager.getInstance().getString("Globalization","SoulW.85",[int(this.greenTxt.text) - param3]);
            }
            this.textPlay(_loc5_,TextFormatLib.format_0xe2ffcd_16px,new Point(170,214));
         }
         this.blueTxt.text = "" + param1;
         this.purpleTxt.text = "" + param2;
         this.greenTxt.text = "" + param3;
      }
      
      public function setLevelUpData(param1:Soul) : void
      {
         if(param1.level > 0)
         {
            this.bgMC.parent && this.bgMC.parent.removeChild(this.bgMC);
            this.bgMC = AssetManager.getMc("KSDDImage");
            this.bgMC.x = Core.stgW / 2;
            this.bgMC.y = Core.stgH - 330;
            this.addChildAt(this.bgMC,0);
            this.clearMC(this.handEffect);
            this.handEffect = this.createMC("HandGreenEffect",-164 + Core.stgW / 2,94.05 + Core.stgH - 300,false,this.handEffectCompleteHandler);
            this.addChild(this.handEffect);
            this.gradeBtn.visible = false;
            this.convertBtn.y = 260;
            this.txtBG3.visible = true;
            this.green_MC.visible = true;
            this.greenTxt.visible = true;
         }
         else
         {
            this.bgMC.parent && this.bgMC.parent.removeChild(this.bgMC);
            this.bgMC = AssetManager.getMc("BJImage");
            this.bgMC.x = Core.stgW / 2;
            this.bgMC.y = Core.stgH - 330;
            this.addChildAt(this.bgMC,0);
            this.clearMC(this.handEffect);
            this.handEffect = this.createMC("HandEffect",-164 + Core.stgW / 2,94.05 + Core.stgH - 330,false,this.handEffectCompleteHandler);
            this.addChild(this.handEffect);
            this.convertBtn.y = 206;
            this.green_MC.visible = false;
            this.txtBG3.visible = false;
            this.greenTxt.visible = false;
         }
      }
      
      private function textPlay(param1:String, param2:TextFormat, param3:Point) : void
      {
         var lab:Label = null;
         var textPlayComplete:Function = null;
         var text:String = param1;
         var textformat:TextFormat = param2;
         var point:Point = param3;
         textPlayComplete = function():void
         {
            lab.parent && lab.parent.removeChild(lab);
            lab = null;
         };
         lab = new Label(text,textformat,[FilterLib.glow_0x272727]);
         lab.x = point.x;
         lab.y = point.y;
         this.addChild(lab);
         TweenLite.to(lab,3.5,{
            "alpha":0,
            "onComplete":textPlayComplete
         });
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.createAllMC();
         var _loc2_:XML = XmlManager.zaohunXml.elements()[0];
         var _loc3_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc3_ < int(_loc2_.@levelUpLimit))
         {
            this.gradeBtn.visible = false;
         }
         else
         {
            this.gradeBtn.visible = true;
         }
         this.showHandler && this.showHandler(param1);
      }
      
      override public function close() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         this.closeHandler && this.closeHandler();
         this.hideAllMC();
         if(this.soulList != null)
         {
            _loc1_ = int(this.soulList.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = this.soulList[_loc2_] as MovieClip;
               _loc3_ && _loc3_.parent && _loc3_.parent.removeChild(_loc3_);
               _loc2_ += 1;
            }
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.bgMC.stop();
         this.bgMC = null;
         AppFacade.instance.removeMediator(SoulMediator.NAME);
      }
   }
}

