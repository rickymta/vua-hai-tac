package worldboat.mediator
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import worldboat.command.WorldBoatStrengthenCommand;
   import worldboat.proxy.WorldBoatStrengthenProxy;
   import worldboat.view.BoatBatchStrengthenWindow;
   import worldboat.view.BoatChangeWindow;
   import worldboat.view.BoatStrengthComp;
   import worldboat.view.WorldBoatStrengthenWindow;
   
   public class WorldBoatStrengthenMediator extends PirateMediator
   {
      
      public static var isOpen:Boolean;
      
      public static const NAME:String = "worldboat.mediator.WorldBoatStrengthenMediator";
      
      private var userBoatLv:int;
      
      private var curBoatLv:int;
      
      private var attV:int;
      
      private var defV:int;
      
      private var hpV:int;
      
      private var levelUpArr:Array = [];
      
      private var bellyStrNum:int;
      
      private var goldStrNum:int;
      
      public function WorldBoatStrengthenMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.worldBoatWin().showHander = this.showHandler;
         this.worldBoatWin().addEventListener(MouseEvent.CLICK,this.onClickHandler);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         if(param1.target is Sprite)
         {
            _loc2_ = param1.target as Sprite;
            if(_loc2_ is Button)
            {
               if(!(_loc2_.text == Globalization.getString("worldBostStr.24") || _loc2_.text == Globalization.getString("MonsterStrength.2")))
               {
                  PopUpCenter.removePopUp(BoatChangeWindow.NAME);
               }
            }
            else
            {
               PopUpCenter.removePopUp(BoatChangeWindow.NAME);
            }
         }
      }
      
      public function worldBoatWin() : WorldBoatStrengthenWindow
      {
         return this.viewComponent as WorldBoatStrengthenWindow;
      }
      
      private function showHandler(param1:Object = null) : void
      {
         isOpen = param1;
         sendNotification(NoticeConst.CS_GET_WORLDBOAT_INFO);
         this.initXml();
      }
      
      private function initXml() : void
      {
         var t:int = 0;
         var isCanUp:int = 0;
         var len:int = int(XmlManager.worldBoat.children().length());
         var i:int = 0;
         while(i < len)
         {
            t = i + 1;
            isCanUp = int(XmlManager.worldBoat.children().(@boatLevel == t).attribute("canUp"));
            if(isCanUp == 0)
            {
               this.levelUpArr.push(t);
            }
            i++;
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_STRENGTHEN_WORLDBOAT,WorldBoatStrengthenCommand);
         facade.registerCommand(NoticeConst.CS_GET_WORLDBOAT_INFO,WorldBoatStrengthenCommand);
         facade.registerCommand(NoticeConst.WORLD_BOAT_FACEID_CHANGE,WorldBoatStrengthenCommand);
         facade.registerCommand(NoticeConst.CS_GETNEPINFO,WorldBoatStrengthenCommand);
         facade.registerCommand(NoticeConst.CS_STRENGTHNEP,WorldBoatStrengthenCommand);
         facade.registerCommand(NoticeConst.CS_SETNEPID,WorldBoatStrengthenCommand);
         facade.registerCommand(NoticeConst.CS_BUY_CROSSSERVER_PET_FREE,WorldBoatStrengthenCommand);
         facade.registerProxy(new WorldBoatStrengthenProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(WorldBoatStrengthenProxy.NAME);
         facade.removeCommand(NoticeConst.CS_STRENGTHEN_WORLDBOAT);
         facade.removeCommand(NoticeConst.CS_GET_WORLDBOAT_INFO);
         facade.removeCommand(NoticeConst.WORLD_BOAT_FACEID_CHANGE);
         facade.removeCommand(NoticeConst.CS_GETNEPINFO);
         facade.removeCommand(NoticeConst.CS_STRENGTHNEP);
         facade.removeCommand(NoticeConst.CS_SETNEPID);
         facade.removeCommand(NoticeConst.CS_BUY_CROSSSERVER_PET_FREE);
         this.worldBoatWin().removeEventListener(MouseEvent.CLICK,this.onClickHandler);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_WORLDBOAT_INFO,NoticeConst.WORLD_BOAT_STRBTN_CLICK,NoticeConst.WORLD_BOAT_MONSTER_CLICK,NoticeConst.SC_STRENGTHEN_WORLDBOAT,NoticeConst.WORLD_BOAT_CHANGE_FACE,NoticeConst.CROSS_SERVER_SHIP_FIGHT_CLEARING,NoticeConst.CROSS_SERVER_SHIP_FIGHT_QUIT,NoticeConst.SC_GETNEPINFO,NoticeConst.WORLDBOAT_SETNEPID,NoticeConst.SC_STRENGTHNEP,NoticeConst.BUY_CROSSSERVER_PET_FREE_COS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var boatMc:MovieClip = null;
         var num:int = 0;
         var notification:INotification = param1;
         var obj:Object = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.SC_GET_WORLDBOAT_INFO:
               this.initComp(obj);
               this.worldBoatWin().upDataBoatFace(obj.boatFace,int(obj.boatLvl));
               break;
            case NoticeConst.WORLD_BOAT_STRBTN_CLICK:
               this.strengthHandler(obj);
               break;
            case NoticeConst.SC_STRENGTHEN_WORLDBOAT:
               this.initComp(obj);
               boatMc = AssetManager.getMc("MC_OpenCabin");
               boatMc.x = 190;
               boatMc.y = 250;
               this.worldBoatWin().boatStrengthenComp.addChild(boatMc);
               boatMc.addEventListener("over",function overHandler(param1:Event):void
               {
                  boatMc.stop();
                  boatMc.parent && boatMc.parent.removeChild(boatMc);
               });
               break;
            case NoticeConst.WORLD_BOAT_CHANGE_FACE:
               this.worldBoatWin().upDataBoatFace(int(obj.curBoatId));
               this.worldBoatWin().boatStrengthenComp.boatCurFaceId = int(obj.curBoatId);
               sendNotification(NoticeConst.WORLD_BOAT_FACEID_CHANGE,int(obj.curBoatId));
               break;
            case NoticeConst.CROSS_SERVER_SHIP_FIGHT_CLEARING:
               this.worldBoatWin().close();
               break;
            case NoticeConst.CROSS_SERVER_SHIP_FIGHT_QUIT:
               this.worldBoatWin().close();
               break;
            case NoticeConst.WORLD_BOAT_MONSTER_CLICK:
               this.worldBoatWin().monsterStrengthPanel.clickStrengthen(obj);
               break;
            case NoticeConst.SC_GETNEPINFO:
               this.worldBoatWin().monsterStrengthPanel.returnGetNepInFo(notification.getBody());
               break;
            case NoticeConst.SC_STRENGTHNEP:
               this.worldBoatWin().monsterStrengthPanel.returnStrengthNep(notification.getBody());
               break;
            case NoticeConst.WORLDBOAT_SETNEPID:
               this.worldBoatWin().monsterStrengthPanel.curNepId = int(obj);
               this.worldBoatWin().monsterStrengthPanel.updateModel();
               break;
            case NoticeConst.BUY_CROSSSERVER_PET_FREE_COS:
               num = int(notification.getBody());
               sendNotification(NoticeConst.CS_BUY_CROSSSERVER_PET_FREE,num);
         }
      }
      
      private function strengthHandler(param1:Object) : void
      {
         var _loc2_:int = int(param1.parent.strengthenType);
         if(_loc2_ == 1)
         {
            if(this.bellyStrNum <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.1"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         else if(_loc2_ == 2)
         {
            if(this.goldStrNum <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         if(!this.judeStrengthen(int(param1.parent.proType)))
         {
            return;
         }
         var _loc3_:int = int(param1.parent.proType);
         var _loc4_:int = int(param1.parent.costBellyOrGold);
         var _loc5_:Object = {
            "type":_loc3_,
            "sType":_loc2_,
            "belGol":_loc4_,
            "Open":isOpen,
            "num":1
         };
         if(_loc2_ == 1)
         {
            if(_loc4_ > MainData.getInstance().userData.belly_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            this.worldBoatWin().boatStrengthenComp.sendStrengthInFo(_loc5_);
         }
         else if(_loc2_ == 2)
         {
            BoatStrengthComp.boatStrengthGold = _loc4_;
            BoatBatchStrengthenWindow._obj = _loc5_;
            PopUpCenter.addPopUp(BoatBatchStrengthenWindow.NAME,this.worldBoatWin().boatStrengthenComp._batchStrengthen,true,true);
         }
      }
      
      private function judeStrengthen(param1:int) : Boolean
      {
         var b:Boolean = false;
         var upB:int = 0;
         var needAtt:int = 0;
         var needDef:int = 0;
         var needHp:int = 0;
         var maxLvl:int = 0;
         var maxAtt:int = 0;
         var maxDef:int = 0;
         var maxHp:int = 0;
         var nextLv:int = 0;
         var needLvAtt:int = 0;
         var needLvDef:int = 0;
         var needLvHp:int = 0;
         var pType:int = param1;
         upB = int(XmlManager.worldBoat.children().(@boatLevel == userBoatLv).attribute("canUp"));
         needAtt = int(XmlManager.worldBoat.children().(@boatLevel == userBoatLv).attribute("attack"));
         needDef = int(XmlManager.worldBoat.children().(@boatLevel == userBoatLv).attribute("defence"));
         needHp = int(XmlManager.worldBoat.children().(@boatLevel == userBoatLv).attribute("life"));
         maxLvl = int(XmlManager.worldBoat.children().length());
         maxAtt = int(XmlManager.worldBoat.children().(@boatLevel == maxLvl).attribute("attack"));
         maxDef = int(XmlManager.worldBoat.children().(@boatLevel == maxLvl).attribute("defence"));
         maxHp = int(XmlManager.worldBoat.children().(@boatLevel == maxLvl).attribute("life"));
         nextLv = this.nextUpLevel();
         needLvAtt = int(XmlManager.worldBoat.children().(@boatLevel == nextLv).attribute("attack"));
         needLvDef = int(XmlManager.worldBoat.children().(@boatLevel == nextLv).attribute("defence"));
         needLvHp = int(XmlManager.worldBoat.children().(@boatLevel == nextLv).attribute("life"));
         if(this.userBoatLv == maxLvl)
         {
            if(pType == 1)
            {
               if(this.attV >= maxAtt)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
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
            else if(pType == 2)
            {
               if(this.defV >= maxDef)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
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
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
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
               b = this.jugeProLevel(pType,maxAtt,maxDef,maxHp,needAtt,needDef,needHp);
               if(!b)
               {
                  return b;
               }
            }
            b = this.jugeProLevel(pType,maxAtt,maxDef,maxHp,needLvAtt,needLvDef,needLvHp);
         }
         return b;
      }
      
      private function jugeProLevel(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : Boolean
      {
         var _loc8_:Boolean = false;
         if(param1 == 1)
         {
            if(this.attV >= param2)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               _loc8_ = false;
            }
            else if(this.attV >= param5)
            {
               if(this.defV >= param6 && this.hpV >= param7)
               {
                  _loc8_ = true;
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.6"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  _loc8_ = false;
               }
            }
            else
            {
               _loc8_ = true;
            }
         }
         else if(param1 == 2)
         {
            if(this.defV >= param3)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               _loc8_ = false;
            }
            else if(this.defV >= param6)
            {
               if(this.attV >= param5 && this.hpV >= param7)
               {
                  _loc8_ = true;
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.6"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  _loc8_ = false;
               }
            }
            else
            {
               _loc8_ = true;
            }
         }
         else if(param1 == 3)
         {
            if(this.hpV >= param4)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               _loc8_ = false;
            }
            else if(this.hpV >= param7)
            {
               if(this.attV >= param5 && this.defV >= param6)
               {
                  _loc8_ = true;
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.6"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  _loc8_ = false;
               }
            }
            else
            {
               _loc8_ = true;
            }
         }
         return _loc8_;
      }
      
      private function nextUpLevel() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.levelUpArr.length)
         {
            if(this.userBoatLv < this.levelUpArr[0])
            {
               return int(this.levelUpArr[0]);
            }
            if(this.userBoatLv == this.levelUpArr[this.levelUpArr.length - 1])
            {
               _loc1_ == int(this.levelUpArr[this.levelUpArr.length - 1]);
               return _loc1_;
            }
            if(this.userBoatLv < this.levelUpArr[this.levelUpArr.length - 1] && this.userBoatLv > this.levelUpArr[this.levelUpArr.length - 2])
            {
               return int(this.levelUpArr[this.levelUpArr.length - 1]);
            }
            if(this.userBoatLv == this.levelUpArr[_loc2_] && this.levelUpArr[_loc2_] != this.levelUpArr[this.levelUpArr.length - 1])
            {
               return int(this.levelUpArr[_loc2_ + 1]);
            }
            if(this.levelUpArr[_loc2_] < this.userBoatLv && this.userBoatLv < this.levelUpArr[_loc2_ + 1])
            {
               return int(this.levelUpArr[_loc2_ + 1]);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function initComp(param1:Object) : void
      {
         var curBoatFace:int = 0;
         var preFace:int = 0;
         var obj:Object = param1;
         this.worldBoatWin().boatStrengthenComp.lvlComp.boatLvl.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.1"),int(obj.boatLvl));
         if(this.userBoatLv == 0)
         {
            this.userBoatLv = int(obj.boatLvl);
         }
         else if(this.userBoatLv != int(obj.boatLvl))
         {
            preFace = int(XmlManager.worldBoat.children().(@boatLevel == userBoatLv).attribute("boatImg"));
            this.curBoatLv = int(XmlManager.worldBoat.children().(@boatLevel == int(obj.boatLvl)).attribute("boatImg"));
            if(this.curBoatLv > preFace)
            {
               this.userBoatLv = int(obj.boatLvl);
            }
         }
         this.userBoatLv = int(obj.boatLvl);
         this.worldBoatWin().boatStrengthenComp.boatLvl = this.userBoatLv;
         curBoatFace = int(XmlManager.worldBoat.children().(@boatLevel == userBoatLv).attribute("boatImg"));
         this.worldBoatWin().boatStrengthenComp.boatCurFaceId = curBoatFace;
         this.worldBoatWin().upDataBoatFace(curBoatFace,int(obj.boatLvl));
         this.attV = int(obj.boatAtt);
         this.defV = int(obj.boatDef);
         this.hpV = int(obj.boatHp);
         this.worldBoatWin().boatValueLb.text = "" + int(this.attV + this.defV + this.hpV / 10);
         this.worldBoatWin().boatStrengthenComp.lvlComp.attValueLb.text = String(obj.boatAtt);
         this.worldBoatWin().boatStrengthenComp.lvlComp.defValueLb.text = String(obj.boatDef);
         this.worldBoatWin().boatStrengthenComp.lvlComp.hpValueLb.text = String(obj.boatHp);
         this.worldBoatWin().boatStrengthenComp.updateCostNum(obj);
         this.bellyStrNum = int(obj.strength_belly);
         this.goldStrNum = int(obj.strength_gold);
         this.worldBoatWin().boatStrengthenComp.leftStrNumLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.8"),this.bellyStrNum);
         this.worldBoatWin().boatStrengthenComp.leftStrongStrNumLb.htmlText = StringUtil.substitute(Globalization.getString("worldBoatStrengthen.9"),this.goldStrNum);
         if(isOpen)
         {
            this.worldBoatWin().boatStrengthenComp.attComp.strBtn.mouseEnabled = false;
            this.worldBoatWin().boatStrengthenComp.attComp.strBtn.filters = [FilterLib.enbaleFilter];
            this.worldBoatWin().boatStrengthenComp.defComp.strBtn.mouseEnabled = false;
            this.worldBoatWin().boatStrengthenComp.defComp.strBtn.filters = [FilterLib.enbaleFilter];
            this.worldBoatWin().boatStrengthenComp.hpComp.strBtn.mouseEnabled = false;
            this.worldBoatWin().boatStrengthenComp.hpComp.strBtn.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this.worldBoatWin().boatStrengthenComp.attComp.strBtn.mouseEnabled = true;
            this.worldBoatWin().boatStrengthenComp.attComp.strBtn.filters = [];
            this.worldBoatWin().boatStrengthenComp.defComp.strBtn.mouseEnabled = true;
            this.worldBoatWin().boatStrengthenComp.defComp.strBtn.filters = [];
            this.worldBoatWin().boatStrengthenComp.hpComp.strBtn.mouseEnabled = true;
            this.worldBoatWin().boatStrengthenComp.hpComp.strBtn.filters = [];
         }
      }
   }
}

