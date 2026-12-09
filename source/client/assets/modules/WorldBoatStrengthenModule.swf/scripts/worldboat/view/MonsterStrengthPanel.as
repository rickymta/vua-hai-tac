package worldboat.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.label.MultiLabel;
   import mx.utils.StringUtil;
   import util.Globalization;
   import worldboat.mediator.WorldBoatStrengthenMediator;
   
   public class MonsterStrengthPanel extends UISprite
   {
      
      public static var ptStrengthenBelly:int;
      
      public static var strongStrengthenMoney:int;
      
      public static var bellyNum:int;
      
      public static var goldNum:int;
      
      public static var nepLevel:int;
      
      public static var nepArr:Array;
      
      private var valueTxt:Label;
      
      private var animationMc:MovieClip;
      
      private var lvlComp:BoatLvlComp;
      
      public var attComp:BoatProComp;
      
      private var strongAttComp:BoatProComp;
      
      public var hpComp:BoatProComp;
      
      private var strongHpComp:BoatProComp;
      
      private var desTxt:MultiLabel;
      
      private var leftStrNumLb:Label;
      
      private var leftStrongStrNumLb:Label;
      
      private var levelUpArr:Array;
      
      private var attV:int;
      
      private var hpV:int;
      
      public var curNepId:int;
      
      private var gold_att_count:int;
      
      private var nepName:Label;
      
      private var nepDes:Label;
      
      public var _batchStrengthen:NepBatchStrengthenWindow;
      
      private var sendObj:Object;
      
      public function MonsterStrengthPanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("worldBoatStrengthenIconBg");
         _loc1_.x = 0;
         _loc1_.y = 20;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("nepValue");
         _loc2_.x = 55;
         _loc2_.y = 10;
         this.addChild(_loc2_);
         this.valueTxt = new Label("",TextFormatLib.gold_14px);
         this.valueTxt.x = _loc2_.x + _loc2_.width + 5;
         this.valueTxt.y = _loc2_.y + 10;
         this.addChild(this.valueTxt);
         var _loc3_:Button = new Button(Globalization.getString("MonsterStrength.2"),TextFormatLib.format_0xFFB932_12px,90);
         _loc3_.x = 55;
         _loc3_.y = 385;
         this.addChild(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.onclick);
         var _loc4_:Button = new Button(Globalization.getString("crossServerPetFreeOpen.5"),TextFormatLib.format_0xFFB932_12px,90);
         _loc4_.x = 180;
         _loc4_.y = 385;
         this.addChild(_loc4_);
         _loc4_.addEventListener(MouseEvent.CLICK,this.openPetFreeHandler);
         this.lvlComp = new BoatLvlComp(true);
         this.lvlComp.x = 355;
         this.lvlComp.y = 25;
         this.addChild(this.lvlComp);
         var _loc5_:UISkin = UIManager.getUISkin("worldBoatStrengthenValueTxt");
         _loc5_.x = 355;
         _loc5_.y = 115;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("worldBoatStrengthenCompBg");
         _loc6_.width = 320;
         _loc6_.height = 265;
         _loc6_.x = 355;
         _loc6_.y = 140;
         this.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("worldBoatStrengthenProBg");
         _loc7_.width = 300;
         _loc7_.height = 80;
         _loc7_.x = 370;
         _loc7_.y = 145;
         this.addChild(_loc7_);
         var _loc8_:TextFormat = new TextFormat("Verdana",14,16774656);
         _loc8_.letterSpacing = 3;
         this.nepName = new Label("",_loc8_,null,false);
         this.nepName.width = 300;
         this.nepName.x = 33;
         this.nepName.y = _loc1_.y + 260;
         this.addChild(this.nepName);
         this.nepName.autoSize = "center";
         _loc8_ = new TextFormat("Verdana",12,16759090);
         var _loc9_:Label = new Label(Globalization.getString("MonsterStrength.15"),_loc8_,null,false);
         _loc9_.x = this.nepName.x - 70;
         _loc9_.y = this.nepName.y + 35;
         _loc9_.autoSize = "left";
         this.addChild(_loc9_);
         this.nepDes = new Label("",TextFormatLib.format_verdana_0xFFF600_12px);
         this.nepDes.x = this.nepName.x - 15;
         this.nepDes.y = this.nepName.y + 35;
         this.nepDes.autoSize = "left";
         this.addChild(this.nepDes);
         this.attComp = new BoatProComp(1,1,true);
         this.attComp.x = 365;
         this.attComp.y = 145;
         this.attComp.updataCost(1,1,XmlManager.worldBoatWar.children()[0].attribute("nepBelly"));
         ptStrengthenBelly = int(XmlManager.worldBoatWar.children()[0].attribute("nepBelly"));
         this.attComp.proValueLb.text = "+" + XmlManager.worldBoatWar.children()[0].attribute("nepAttack");
         this.addChild(this.attComp);
         this.strongAttComp = new BoatProComp(1,2,true);
         this.strongAttComp.x = this.attComp.x + 130;
         this.strongAttComp.y = this.attComp.y;
         this.strongAttComp.updataCost(1,2,XmlManager.worldBoatWar.children()[0].attribute("nepGold"));
         strongStrengthenMoney = int(XmlManager.worldBoatWar.children()[0].attribute("nepGold"));
         this.strongAttComp.proValueLb.text = "+" + XmlManager.worldBoatWar.children()[0].attribute("nepAttack");
         this.addChild(this.strongAttComp);
         _loc7_ = UIManager.getUISkin("worldBoatStrengthenProBg");
         _loc7_.width = 300;
         _loc7_.height = 80;
         _loc7_.x = 370;
         _loc7_.y = 145 + 85;
         this.addChild(_loc7_);
         this.hpComp = new BoatProComp(3,1,true);
         this.hpComp.x = 365;
         this.hpComp.y = _loc7_.y;
         this.hpComp.updataCost(1,1,XmlManager.worldBoatWar.children()[0].attribute("nepBelly"));
         this.hpComp.proValueLb.text = "+" + XmlManager.worldBoatWar.children()[0].attribute("nepPhysique");
         this.addChild(this.hpComp);
         this.strongHpComp = new BoatProComp(3,2,true);
         this.strongHpComp.x = this.hpComp.x + 130;
         this.strongHpComp.y = this.hpComp.y;
         this.strongHpComp.updataCost(1,2,XmlManager.worldBoatWar.children()[0].attribute("nepGold"));
         this.strongHpComp.proValueLb.text = "+" + XmlManager.worldBoatWar.children()[0].attribute("nepPhysique");
         this.addChild(this.strongHpComp);
         this.desTxt = new MultiLabel(300,90,TextFormatLib.white_12px);
         this.desTxt.x = 375;
         this.desTxt.y = 320;
         this.desTxt.htmlText = Globalization.getString("MonsterStrength.8");
         this.addChild(this.desTxt);
         var _loc10_:Label = new Label(Globalization.getString("worldBoatStr.20"),TextFormatLib.format_0xFFB932_14px);
         _loc10_.x = 375;
         _loc10_.y = 175;
         this.addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("MonsterStrength.7"),TextFormatLib.format_0xFFB932_14px);
         _loc11_.x = _loc10_.x;
         _loc11_.y = 145 + 85 + 30;
         this.addChild(_loc11_);
         this.leftStrNumLb = new Label("",TextFormatLib.format_0xffed98_12px);
         this.leftStrNumLb.x = 375 - 10;
         this.leftStrNumLb.y = _loc11_.y + 145;
         this.addChild(this.leftStrNumLb);
         this.leftStrongStrNumLb = new Label("",TextFormatLib.format_0xffed98_12px);
         this.leftStrongStrNumLb.x = this.leftStrNumLb.x + 160;
         this.leftStrongStrNumLb.y = this.leftStrNumLb.y;
         this.addChild(this.leftStrongStrNumLb);
         this.leftStrNumLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.8"),0);
         this.leftStrongStrNumLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.9"),0);
         this.initXml();
      }
      
      private function initXml() : void
      {
         var len:int;
         var xmlObj:Object;
         var i:int = 0;
         var t:int = 0;
         var isCanUp:int = 0;
         var item:XML = null;
         var str:String = null;
         var obj:Object = null;
         this.levelUpArr = [];
         len = int(XmlManager.worldBoat.children().length());
         i = 0;
         while(i < len)
         {
            t = i + 1;
            isCanUp = int(XmlManager.worldNeptuneValue.children().(@nepLevel == t).attribute("canUp"));
            if(isCanUp == 0)
            {
               this.levelUpArr.push(t);
            }
            i++;
         }
         nepArr = [];
         xmlObj = XmlManager.initXmlToObj(XmlManager.worldNeptune,"@ID");
         for each(item in xmlObj)
         {
            str = item.elements().@name;
            obj = new Object();
            obj.id = int(item.@ID[0]);
            obj.name = item.@name[0].toString();
            obj.artID = int(item.@artID[0]);
            obj.isOK = false;
            nepArr.push(obj);
         }
      }
      
      private function onclick(param1:MouseEvent) : void
      {
         PopUpCenter.removePopUp(BoatChangeWindow.NAME);
         var _loc2_:BoatChangeWindow = new BoatChangeWindow(0,this.curNepId,true);
         PopUpCenter.addPopUp(BoatChangeWindow.NAME,_loc2_,true);
      }
      
      private function openPetFreeHandler(param1:MouseEvent) : void
      {
         var stt:String;
         var needGold:int = 0;
         var okHandler:Function = null;
         var str:String = null;
         var e:MouseEvent = param1;
         okHandler = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Gl.25"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.BUY_CROSSSERVER_PET_FREE_COS,needGold);
         };
         var needLvl:int = int(XmlManager.worldBoatWar.children()[0].attribute("freeVip"));
         needGold = int(XmlManager.worldBoatWar.children()[0].attribute("freeGold"));
         if(ModuleData.crossServerPetIsFree)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossServerPetFreeOpen.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().userData.vip < needLvl)
         {
            str = StringUtil.substitute(Globalization.getString("crossServerPetFreeOpen.1"),needLvl);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":str,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         stt = StringUtil.substitute(Globalization.getString("crossServerPetFreeOpen.2"),needLvl,needGold);
         PopUpCenter.confirmWin(stt,okHandler,null,0,true);
      }
      
      public function clickStrengthen(param1:Object) : void
      {
         var _loc2_:int = int(param1.parent.strengthenType);
         var _loc3_:int = int(param1.parent.proType);
         var _loc4_:WorldBoatStrengthenMediator = AppFacade.instance.retrieveMediator(WorldBoatStrengthenMediator.NAME) as WorldBoatStrengthenMediator;
         if(_loc2_ == 1)
         {
            if(bellyNum <= 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.1"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         else if(_loc2_ == 2)
         {
            if(goldNum <= 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         if(!this.judeStrengthen(_loc3_))
         {
            return;
         }
         var _loc5_:int = int(param1.parent.costBellyOrGold);
         this.sendObj = {};
         this.sendObj.$attrtype = _loc3_ == 3 ? 2 : 1;
         this.sendObj.$strType = _loc2_;
         if(_loc2_ == 1)
         {
            if(_loc5_ > MainData.getInstance().userData.belly_num)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            this.sendStrengthInFo(1);
         }
         else if(_loc2_ == 2)
         {
            PopUpCenter.removePopUp(NepBatchStrengthenWindow.NAME);
            this._batchStrengthen = new NepBatchStrengthenWindow(this.sendStrengthInFo);
            PopUpCenter.addPopUp(NepBatchStrengthenWindow.NAME,this._batchStrengthen,true,true);
         }
      }
      
      private function sendStrengthInFo(param1:int) : void
      {
         this.sendObj.num = param1;
         AppFacade.instance.sendNotification(NoticeConst.CS_STRENGTHNEP,this.sendObj);
      }
      
      private function judeStrengthen(param1:int) : Boolean
      {
         var b:Boolean = false;
         var upB:int = 0;
         var needAtt:int = 0;
         var needHp:int = 0;
         var maxLvl:int = 0;
         var maxAtt:int = 0;
         var maxHp:int = 0;
         var nextLv:int = 0;
         var needLvAtt:int = 0;
         var needLvHp:int = 0;
         var pType:int = param1;
         upB = int(XmlManager.worldNeptuneValue.children().(@nepLevel == nepLevel).attribute("canUp"));
         needAtt = int(XmlManager.worldNeptuneValue.children().(@nepLevel == nepLevel).attribute("attack"));
         needHp = int(XmlManager.worldNeptuneValue.children().(@nepLevel == nepLevel).attribute("physique"));
         maxLvl = int(XmlManager.worldNeptuneValue.children().length());
         maxAtt = int(XmlManager.worldNeptuneValue.children().(@nepLevel == maxLvl).attribute("attack"));
         maxHp = int(XmlManager.worldNeptuneValue.children().(@nepLevel == maxLvl).attribute("physique"));
         nextLv = this.nextUpLevel();
         needLvAtt = int(XmlManager.worldNeptuneValue.children().(@nepLevel == nextLv).attribute("attack"));
         needLvHp = int(XmlManager.worldNeptuneValue.children().(@nepLevel == nextLv).attribute("physique"));
         if(nepLevel == maxLvl)
         {
            if(pType == 1)
            {
               if(this.attV >= maxAtt)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.5"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  b = false;
               }
               else
               {
                  b = true;
               }
            }
            else if(pType == 3)
            {
               if(this.hpV >= maxHp)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.5"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  b = false;
               }
               else
               {
                  b = true;
               }
            }
         }
         else
         {
            if(upB == 0)
            {
               b = this.jugeProLevel(pType,maxAtt,maxHp,needAtt,needHp);
               if(!b)
               {
                  return b;
               }
            }
            b = this.jugeProLevel(pType,maxAtt,maxHp,needLvAtt,needLvHp);
         }
         return b;
      }
      
      private function jugeProLevel(param1:int, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         var _loc6_:Boolean = false;
         if(param1 == 1)
         {
            if(this.attV >= param2)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               _loc6_ = false;
            }
            else if(this.attV >= param4)
            {
               if(this.hpV >= param5)
               {
                  _loc6_ = true;
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.6"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  _loc6_ = false;
               }
            }
            else
            {
               _loc6_ = true;
            }
         }
         else if(param1 == 3)
         {
            if(this.hpV >= param3)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               _loc6_ = false;
            }
            else if(this.hpV >= param5)
            {
               if(this.attV >= param4)
               {
                  _loc6_ = true;
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.6"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  _loc6_ = false;
               }
            }
            else
            {
               _loc6_ = true;
            }
         }
         return _loc6_;
      }
      
      private function nextUpLevel() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.levelUpArr.length)
         {
            if(nepLevel < this.levelUpArr[0])
            {
               _loc1_ = int(this.levelUpArr[0]);
               break;
            }
            if(nepLevel == this.levelUpArr[this.levelUpArr.length - 1])
            {
               _loc1_ == int(this.levelUpArr[this.levelUpArr.length - 1]);
               break;
            }
            if(nepLevel < this.levelUpArr[this.levelUpArr.length - 1] && nepLevel > this.levelUpArr[this.levelUpArr.length - 2])
            {
               _loc1_ = int(this.levelUpArr[this.levelUpArr.length - 1]);
               break;
            }
            if(nepLevel == this.levelUpArr[_loc2_] && this.levelUpArr[_loc2_] != this.levelUpArr[this.levelUpArr.length - 1])
            {
               _loc1_ = int(this.levelUpArr[_loc2_ + 1]);
               break;
            }
            if(this.levelUpArr[_loc2_] < nepLevel && nepLevel < this.levelUpArr[_loc2_ + 1])
            {
               _loc1_ = int(this.levelUpArr[_loc2_ + 1]);
               break;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function returnGetNepInFo(param1:Object) : void
      {
         this.curNepId = param1.cur_id;
         this.updateObj(param1);
         this.updateModel();
      }
      
      public function returnStrengthNep(param1:Object) : void
      {
         var boatMc:MovieClip = null;
         var obj:Object = param1;
         boatMc = AssetManager.getMc("MC_OpenCabin");
         boatMc.x = 190;
         boatMc.y = 250;
         this.addChild(boatMc);
         boatMc.addEventListener("over",function overHandler(param1:Event):void
         {
            boatMc.stop();
            boatMc.parent && boatMc.parent.removeChild(boatMc);
         });
         this.updateObj(obj);
      }
      
      private function updateObj(param1:Object) : void
      {
         var _loc5_:int = 0;
         nepLevel = param1.nepLvl;
         this.attV = param1.cur_attck;
         this.hpV = param1.cur_physique;
         this.lvlComp.boatLvl.htmlText = StringUtil.substitute(Globalization.getString("MonsterStrength.6"),nepLevel);
         this.lvlComp.attValueLb.text = (this.attV - 2000).toString();
         this.lvlComp.hpValueLb.text = (this.hpV - 16000).toString();
         bellyNum = param1.strength_belly;
         goldNum = param1.strength_gold;
         this.leftStrNumLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.8"),bellyNum);
         this.leftStrongStrNumLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.9"),goldNum);
         this.valueTxt.text = int(this.attV * (this.hpV - 8000) / 10000).toString();
         var _loc2_:int = int(XmlManager.worldBoatWar.children()[0].attribute("nepGold"));
         var _loc3_:int = int(XmlManager.worldBoatWar.children()[0].attribute("nepGoldAdd"));
         strongStrengthenMoney = _loc2_ + _loc3_ * param1.gold_att_count;
         this.strongAttComp.updataCost(1,2,strongStrengthenMoney);
         this.strongHpComp.updataCost(1,2,strongStrengthenMoney);
         var _loc4_:int = 0;
         while(_loc4_ < param1.all_actived_ids.length)
         {
            _loc5_ = 0;
            while(_loc5_ < nepArr.length)
            {
               if(param1.all_actived_ids[_loc4_] == nepArr[_loc5_].id && !nepArr[_loc5_].isOK)
               {
                  nepArr[_loc5_].isOK = true;
                  break;
               }
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      public function updateModel() : void
      {
         var i:int = 0;
         if(this.animationMc != null)
         {
            if(this.animationMc.parent)
            {
               this.animationMc.parent.removeChild(this.animationMc);
               this.animationMc = null;
            }
         }
         this.animationMc = new MovieClip();
         this.animationMc = AssetManager.getMc("nepModel_" + XmlManager.worldNeptune.children().(@ID == curNepId).attribute("artID"));
         this.animationMc.x = 170;
         this.animationMc.y = 255;
         this.addChild(this.animationMc);
         i = 0;
         while(i < nepArr.length)
         {
            if(nepArr[i].id == this.curNepId)
            {
               this.nepName.text = nepArr[i].name;
               break;
            }
            i++;
         }
         this.nepDes.text = XmlManager.worldNeptune.children().(@ID == curNepId).attribute("effectDesc");
      }
   }
}

