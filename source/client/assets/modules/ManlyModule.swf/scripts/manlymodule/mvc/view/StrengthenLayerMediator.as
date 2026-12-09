package manlymodule.mvc.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDetailData;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.NoticeConst;
   import manlymodule.mvc.model.DataProxy;
   import manlymodule.mvc.model.ServiceProxy;
   import manlymodule.mvc.view.components.ManlyBackWindow;
   import manlymodule.mvc.view.components.StrengthenLayerComp;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class StrengthenLayerMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "manlymodule.mvc.view.StrengthenLayerMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var curMcArr:Array = [];
      
      private var attPropMaxValueArr:Array = [];
      
      private var defPropMaxValueArr:Array = [];
      
      private var hpPropMaxValueArr:Array = [];
      
      private var sawluPropMaxValueArr:Array = [];
      
      private var backWin:ManlyBackWindow;
      
      private var backManlyArr:Array = [];
      
      private var bloodChangeB:Boolean = false;
      
      public function StrengthenLayerMediator(param1:StrengthenLayerComp)
      {
         super(NAME,param1);
         this.comp.showHander = this.showHandler;
         this.comp.closeHander = this.closeHandler;
      }
      
      private function closeHandler() : void
      {
         this._dataProxy.dataVO.attackChange = this._dataProxy.dataVO.attack;
         this._dataProxy.dataVO.defenseChange = this._dataProxy.dataVO.defense;
         this._dataProxy.dataVO.hpChange = this._dataProxy.dataVO.hp;
         this._dataProxy.dataVO.terriorChange = this._dataProxy.dataVO.terrior;
         this._dataProxy.dataVO.sawluChange = this._dataProxy.dataVO.sawlu;
         sendNotification(NoticeConst.REFRESH_PRO_VALUE);
         this.bloodChangeB = false;
      }
      
      private function showHandler(param1:Object) : void
      {
         this.comp.refreshHeroListAddHero();
         this.refreshBallNum();
         this.comp.changeBtnEnabel(false);
         this.comp.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmHandler);
         this.comp.resetBtn.addEventListener(MouseEvent.CLICK,this.resetHandler);
         this.comp.manlyBackBtn.addEventListener(MouseEvent.CLICK,this.backWinHandler);
         this.comp.manlyHeroList.setSelected();
         this.initMaxArr();
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this.comp.manlyHeroBtn.addEventListener(MouseEvent.CLICK,this.lookManlyHeroHandler);
      }
      
      private function backWinHandler(param1:MouseEvent) : void
      {
         this.backWin = new ManlyBackWindow();
         this.backWin.backData = this.comp.backHeroData;
         this.backWin.getLowAndNeedGradeFun();
         this.backWin.addContainer();
         PopUpCenter.addPopUp(ManlyBackWindow.NAME,this.backWin,true,true);
      }
      
      private function lookManlyHeroHandler(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var curNeedLv:int = 0;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            if(MainData.getInstance().groupData.roleModle.htid == this.comp.curHeroHtid)
            {
               sendNotification(NoticeConst.MANLY_ADV_LOOKHERO,{"needHeroTid":this.comp.curHeroHtid});
            }
            else
            {
               curNeedLv = int(XmlManager.manlyHeroXML.children().(@needHeroTid == comp.curHeroHtid).attribute("needHeroLevel"));
               if(MainData.getInstance().manlyData.judeTwoManlyHero(this.comp.curHeroHtid))
               {
                  sendNotification(NoticeConst.LOOK_MANLY_TWO_HEROINFO,{
                     "needHeroTid":this.comp.curHeroHtid,
                     "needHeroLevel":curNeedLv
                  });
               }
               else
               {
                  sendNotification(NoticeConst.MANLY_ADV_LOOKHERO,{
                     "needHeroTid":this.comp.curHeroHtid,
                     "needHeroLevel":curNeedLv
                  });
               }
            }
         }
      }
      
      private function initMaxArr() : void
      {
         var len:int;
         var i:int;
         var curMaxValue:int = 0;
         var curSawluMaxValue:int = 0;
         var curAttAddProp:int = 0;
         var gradeAttMaxValue:int = 0;
         var curDefAddProp:int = 0;
         var gradeDefMaxValue:int = 0;
         var curHpAddProp:int = 0;
         var gradeHpMaxValue:int = 0;
         var curSawluAddProp:int = 0;
         var gradeSawluMaxValue:int = 0;
         this.attPropMaxValueArr = [];
         this.defPropMaxValueArr = [];
         this.hpPropMaxValueArr = [];
         this.sawluPropMaxValueArr = [];
         len = int(XmlManager.manlyPropertyXML.children().length());
         i = 0;
         while(i < len)
         {
            if(i == 0)
            {
               curMaxValue = int(XmlManager.manlyPropertyXML.children().(@id == i).attribute("upgradeNeed")[0]);
               curSawluMaxValue = int(XmlManager.manlyPropertyXML.children().(@id == i).attribute("AshuraUpgrade")[0]);
            }
            else
            {
               curMaxValue = this.comp.dominnerNumArr[i] - this.comp.dominnerNumArr[i - 1];
               curSawluMaxValue = this.comp.sawluNumArr[i] - this.comp.sawluNumArr[i - 1];
            }
            curAttAddProp = int(XmlManager.manlyPropertyXML.children().(@id == i).attribute("forceModulus")[0]);
            gradeAttMaxValue = int(curAttAddProp * curMaxValue);
            this.attPropMaxValueArr.push(gradeAttMaxValue);
            curDefAddProp = int(XmlManager.manlyPropertyXML.children().(@id == i).attribute("knowledgeModulus")[0]);
            gradeDefMaxValue = int(curDefAddProp * curMaxValue);
            this.defPropMaxValueArr.push(gradeDefMaxValue);
            curHpAddProp = int(XmlManager.manlyPropertyXML.children().(@id == i).attribute("DomineerModulus")[0]);
            gradeHpMaxValue = int(curHpAddProp * curMaxValue);
            this.hpPropMaxValueArr.push(gradeHpMaxValue);
            curSawluAddProp = int(XmlManager.manlyPropertyXML.children().(@id == i).attribute("AshuraModulus")[0]);
            gradeSawluMaxValue = int(curSawluAddProp * curSawluMaxValue);
            this.sawluPropMaxValueArr.push(gradeSawluMaxValue);
            i++;
         }
      }
      
      private function refreshBallNum() : void
      {
         this.comp.littleTxt1.text = String(this._dataProxy.dataVO.attackChange);
         this.comp.littleTxt2.text = String(this._dataProxy.dataVO.defenseChange);
         this.comp.littleTxt3.text = String(this._dataProxy.dataVO.hpChange);
         this.comp.littleTxt4.text = String(this._dataProxy.dataVO.terriorChange);
         this.comp.littleTxt5.text = String(this._dataProxy.dataVO.sawluChange);
      }
      
      private function confirmHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this.comp.changeBtnEnabel(false);
            _loc2_ = this._dataProxy.dataVO.attack - this._dataProxy.dataVO.attackChange;
            _loc3_ = this._dataProxy.dataVO.defense - this._dataProxy.dataVO.defenseChange;
            _loc4_ = this._dataProxy.dataVO.hp - this._dataProxy.dataVO.hpChange;
            _loc5_ = this._dataProxy.dataVO.terrior - this._dataProxy.dataVO.terriorChange;
            _loc6_ = this._dataProxy.dataVO.sawlu - this._dataProxy.dataVO.sawluChange;
            _loc7_ = new Object();
            _loc7_.attack = _loc2_;
            _loc7_.defense = _loc3_;
            _loc7_.hp = _loc4_;
            _loc7_.master = _loc5_;
            _loc7_.xiuluo = _loc6_;
            if(this.comp.curHeroHtid == MainData.getInstance().groupData.roleModle.htid)
            {
               if(_loc2_ == 0 && _loc3_ == 0 && _loc4_ == 0 && _loc5_ == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ManlyModuleTxt.14"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc2_ != 0)
               {
                  if(this.comp.attGLvl >= this.comp.territoryLv)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("manlyRoleHero.3"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     this.comp.changeBtnEnabel(true);
                     return;
                  }
               }
               if(_loc3_ != 0)
               {
                  if(this.comp.defGLvl >= this.comp.territoryLv)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("manlyRoleHero.3"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     this.comp.changeBtnEnabel(true);
                     return;
                  }
               }
               if(_loc4_ != 0)
               {
                  if(this.comp.hpGLvl >= this.comp.territoryLv)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("manlyRoleHero.3"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     this.comp.changeBtnEnabel(true);
                     return;
                  }
               }
            }
            else if(MainData.getInstance().manlyData.manlyLv != 0)
            {
               if(MainData.getInstance().manlyData.judeTwoManlyHero(this.comp.curHeroHtid))
               {
                  if(_loc2_ != 0)
                  {
                     if(this.comp.attGLvl >= this.comp.sawluGLvl)
                     {
                     }
                  }
                  if(_loc3_ != 0)
                  {
                     if(this.comp.defGLvl >= this.comp.sawluGLvl)
                     {
                     }
                  }
                  if(_loc4_ != 0)
                  {
                     if(this.comp.hpGLvl >= this.comp.sawluGLvl)
                     {
                     }
                  }
               }
               if(_loc2_ == 0 && _loc3_ == 0 && _loc4_ == 0 && _loc6_ == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ManlyModuleTxt.14"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
            else if(_loc2_ == 0 && _loc3_ == 0 && _loc4_ == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("ManlyModuleTxt.14"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            this._serviceProxy.addProperty(this.comp.curHeroHtid,_loc7_);
         }
      }
      
      private function resetHandler(param1:MouseEvent) : void
      {
         this.comp.changeBtnEnabel(false);
         if(this.comp.curHeroHtid != 0)
         {
            this.comp.refreshModle(this.comp.curHeroHtid);
            this._dataProxy.dataVO.attackChange = this._dataProxy.dataVO.attack;
            this._dataProxy.dataVO.defenseChange = this._dataProxy.dataVO.defense;
            this._dataProxy.dataVO.hpChange = this._dataProxy.dataVO.hp;
            this._dataProxy.dataVO.terriorChange = this._dataProxy.dataVO.terrior;
            this._dataProxy.dataVO.sawluChange = this._dataProxy.dataVO.sawlu;
            sendNotification(NoticeConst.REFRESH_PRO_VALUE);
            this.refreshBallNum();
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SELECT_MANLY_HERO,NoticeConst.CHANGE_PROPER_VALUE,NoticeConst.REFRESH_ADDPRO_HERO,NoticeConst.MANLY_HERO_SUC,NoticeConst.MANLY_BACK_TO_TELL,NoticeConst.MANLY_BACK_REFRESH_MODEL,NoticeConst.MANLY_BACK_REFRESH_GOLDANDITEM,NoticeConst.MANLY_BACK_SUCCESS,NoticeConst.MANLYTWO_HERO_SUC_TWO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = null;
         var _loc7_:int = 0;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.SELECT_MANLY_HERO:
               this._dataProxy.dataVO.attackChange = this._dataProxy.dataVO.attack;
               this._dataProxy.dataVO.defenseChange = this._dataProxy.dataVO.defense;
               this._dataProxy.dataVO.hpChange = this._dataProxy.dataVO.hp;
               this._dataProxy.dataVO.terriorChange = this._dataProxy.dataVO.terrior;
               sendNotification(NoticeConst.REFRESH_PRO_VALUE);
               this.comp.refreshModle(uint(this._noteBody));
               this.refreshBallNum();
               this.comp.changeBtnEnabel(false);
               this.bloodChangeB = false;
               break;
            case NoticeConst.CHANGE_PROPER_VALUE:
               _loc2_ = int(this._noteBody.type);
               _loc3_ = int(this._noteBody.id);
               this.changeProValue(_loc3_,_loc2_);
               break;
            case NoticeConst.REFRESH_ADDPRO_HERO:
               this.comp.refreshModle(uint(this._noteBody));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("ManlyModuleTxt.15"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               this.bloodChangeB = true;
               if(this.bloodChangeB)
               {
                  if(MainData.getInstance().tavernData.hasHero(uint(this._noteBody)))
                  {
                     _loc6_ = MainData.getInstance().tavernData.getHeroInfo(uint(this._noteBody));
                  }
                  else if(MainData.getInstance().groupData.hasHeroByHtid(uint(this._noteBody)))
                  {
                     _loc6_ = MainData.getInstance().groupData.indexHeroByHtid(uint(this._noteBody));
                  }
                  _loc7_ = int(_loc6_.hid);
                  sendNotification(NoticeConst.FRESH_HERO_PROPERTY,[_loc7_]);
               }
               this.bloodChangeB = false;
               break;
            case NoticeConst.MANLY_HERO_SUC:
            case NoticeConst.MANLYTWO_HERO_SUC_TWO:
               this.comp.manlyHeroList.firstModeId = int(this._noteBody);
               this.comp.close();
               break;
            case NoticeConst.MANLY_BACK_TO_TELL:
               this._serviceProxy.backManlyInfo(this.comp.curHeroHtid,this._noteBody);
               break;
            case NoticeConst.MANLY_BACK_REFRESH_MODEL:
               this.comp.refreshModle(uint(this._noteBody));
               break;
            case NoticeConst.MANLY_BACK_REFRESH_GOLDANDITEM:
               _loc4_ = int(this._noteBody.tid);
               _loc5_ = int(this._noteBody.backNum);
               this.backManlyArr[_loc4_] = _loc5_;
               this.backWin.updateItemNumAndGoldNum(this.backManlyArr);
               break;
            case NoticeConst.MANLY_BACK_SUCCESS:
               if(PopUpCenter.containsWin(ManlyBackWindow.NAME))
               {
                  PopUpCenter.removePopUp(ManlyBackWindow.NAME);
               }
               this.refreshBallNum();
         }
      }
      
      private function judeMaxValue(param1:int, param2:int, param3:Boolean = false) : Boolean
      {
         var _loc4_:int = 0;
         if(param3)
         {
            _loc4_ = int(this.comp.sawluNumArr[param1]);
         }
         else
         {
            _loc4_ = int(this.comp.dominnerNumArr[param1]);
         }
         if(param2 == _loc4_)
         {
            return true;
         }
         return false;
      }
      
      private function judeTerriotoryMaxValue(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = int(this.comp.territoryNumArr[param1]);
         if(param2 == _loc3_)
         {
            return true;
         }
         return false;
      }
      
      private function changeProValue(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         this.curMcArr = [];
         switch(param1)
         {
            case 0:
               if(param2 == 1)
               {
                  if(this._dataProxy.dataVO.terrior == this._dataProxy.dataVO.terriorChange)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.16"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  --this.comp.territoryCurNum;
                  this._dataProxy.dataVO.terriorChange += 1;
               }
               else if(param2 == 2)
               {
                  if(this.judeTerriotoryMaxValue(this.comp.territoryLv,this.comp.territoryCurNum))
                  {
                     if(this.comp.territoryLv == this.comp.territoryNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.terriorChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.territoryNumArr[this.comp.territoryNumArr.length - 1]) - this.comp.territoryCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc8_ += 1;
                  this.comp.territoryCurNum += 1;
                  --this._dataProxy.dataVO.terriorChange;
               }
               else
               {
                  if(this.judeTerriotoryMaxValue(this.comp.territoryLv,this.comp.territoryCurNum))
                  {
                     if(this.comp.territoryLv == this.comp.territoryNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.terriorChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.territoryNumArr[this.comp.territoryNumArr.length - 1]) - this.comp.territoryCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc10_ = int(this.comp.territoryNumArr[this.comp.territoryLv] - this.comp.territoryCurNum);
                  if(this._dataProxy.dataVO.terriorChange > _loc10_)
                  {
                     this.comp.territoryCurNum += _loc10_;
                     this._dataProxy.dataVO.terriorChange -= _loc10_;
                  }
                  else
                  {
                     this.comp.territoryCurNum += this._dataProxy.dataVO.terriorChange;
                     this._dataProxy.dataVO.terriorChange = 0;
                  }
               }
               this.comp.territoryBarCom.proBar.proValueArr = this.comp.territoryNumArr;
               this.comp.territoryBarCom.proBar.curProLvl = this.comp.territoryLv;
               this.comp.territoryBarCom.proBar.updateProgressByVal(this.comp.territoryCurNum,this.comp.territoryMaxNum);
               break;
            case 3:
               if(param2 == 1)
               {
                  if(this._dataProxy.dataVO.attack == this._dataProxy.dataVO.attackChange)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.16"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  --this.comp.attCurNum;
                  this._dataProxy.dataVO.attackChange += 1;
               }
               else if(param2 == 2)
               {
                  if(this.judeMaxValue(this.comp.attGLvl,this.comp.attCurNum))
                  {
                     if(this.comp.attGLvl == this.comp.dominnerNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.attackChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.dominnerNumArr[this.comp.dominnerNumArr.length - 1]) - this.comp.attCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc4_ += 1;
                  this.comp.attCurNum += 1;
                  --this._dataProxy.dataVO.attackChange;
               }
               else
               {
                  if(this.judeMaxValue(this.comp.attGLvl,this.comp.attCurNum))
                  {
                     if(this.comp.attGLvl == this.comp.dominnerNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.attackChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.dominnerNumArr[this.comp.dominnerNumArr.length - 1]) - this.comp.attCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc11_ = int(this.comp.dominnerNumArr[this.comp.attGLvl] - this.comp.attCurNum);
                  if(this._dataProxy.dataVO.attackChange > _loc11_)
                  {
                     this.comp.attCurNum += _loc11_;
                     this._dataProxy.dataVO.attackChange -= _loc11_;
                  }
                  else
                  {
                     this.comp.attCurNum += this._dataProxy.dataVO.attackChange;
                     this._dataProxy.dataVO.attackChange = 0;
                  }
               }
               this.comp.attBarCom.proBar.proValueArr = this.comp.dominnerNumArr;
               this.comp.attBarCom.proBar.curProLvl = this.comp.attGLvl;
               this.comp.attBarCom.proBar.updateProgressByVal(this.comp.attCurNum,this.comp.attMaxNum);
               this.countProp(1,this.comp.attGLvl,this.comp.attCurNum);
               break;
            case 1:
               if(param2 == 1)
               {
                  if(this._dataProxy.dataVO.defense == this._dataProxy.dataVO.defenseChange)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.16"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  --this.comp.defCurNum;
                  this._dataProxy.dataVO.defenseChange += 1;
               }
               else if(param2 == 2)
               {
                  if(this.judeMaxValue(this.comp.defGLvl,this.comp.defCurNum))
                  {
                     if(this.comp.defGLvl == this.comp.dominnerNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.defenseChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.dominnerNumArr[this.comp.dominnerNumArr.length - 1]) - this.comp.defCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc5_ += 1;
                  this.comp.defCurNum += 1;
                  --this._dataProxy.dataVO.defenseChange;
               }
               else
               {
                  if(this.judeMaxValue(this.comp.defGLvl,this.comp.defCurNum))
                  {
                     if(this.comp.defGLvl == this.comp.dominnerNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.defenseChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.dominnerNumArr[this.comp.dominnerNumArr.length - 1]) - this.comp.defCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc12_ = int(this.comp.dominnerNumArr[this.comp.defGLvl] - this.comp.defCurNum);
                  if(this._dataProxy.dataVO.defenseChange > _loc12_)
                  {
                     this.comp.defCurNum += _loc12_;
                     this._dataProxy.dataVO.defenseChange -= _loc12_;
                  }
                  else
                  {
                     this.comp.defCurNum += this._dataProxy.dataVO.defenseChange;
                     this._dataProxy.dataVO.defenseChange = 0;
                  }
               }
               this.comp.defenseBarCom.proBar.proValueArr = this.comp.dominnerNumArr;
               this.comp.defenseBarCom.proBar.curProLvl = this.comp.defGLvl;
               this.comp.defenseBarCom.proBar.updateProgressByVal(this.comp.defCurNum,this.comp.defMaxNum);
               this.countProp(2,this.comp.defGLvl,this.comp.defCurNum);
               break;
            case 2:
               if(param2 == 1)
               {
                  if(this._dataProxy.dataVO.hp == this._dataProxy.dataVO.hpChange)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.16"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  --this.comp.bloodCurNum;
                  this._dataProxy.dataVO.hpChange += 1;
               }
               else if(param2 == 2)
               {
                  if(this.judeMaxValue(this.comp.hpGLvl,this.comp.bloodCurNum))
                  {
                     if(this.comp.hpGLvl == this.comp.dominnerNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.hpChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.dominnerNumArr[this.comp.dominnerNumArr.length - 1]) - this.comp.bloodCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc6_ += 1;
                  this.comp.bloodCurNum += 1;
                  --this._dataProxy.dataVO.hpChange;
                  this.bloodChangeB = true;
               }
               else
               {
                  if(this.judeMaxValue(this.comp.hpGLvl,this.comp.bloodCurNum))
                  {
                     if(this.comp.hpGLvl == this.comp.dominnerNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.hpChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.dominnerNumArr[this.comp.dominnerNumArr.length - 1]) - this.comp.bloodCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc13_ = int(this.comp.dominnerNumArr[this.comp.hpGLvl] - this.comp.bloodCurNum);
                  if(this._dataProxy.dataVO.hpChange > _loc13_)
                  {
                     this.comp.bloodCurNum += _loc13_;
                     this._dataProxy.dataVO.hpChange -= _loc13_;
                     this.bloodChangeB = true;
                  }
                  else
                  {
                     this.comp.bloodCurNum += this._dataProxy.dataVO.hpChange;
                     this._dataProxy.dataVO.hpChange = 0;
                     this.bloodChangeB = true;
                  }
               }
               this.comp.bloodBarCom.proBar.proValueArr = this.comp.dominnerNumArr;
               this.comp.bloodBarCom.proBar.curProLvl = this.comp.hpGLvl;
               this.comp.bloodBarCom.proBar.updateProgressByVal(this.comp.bloodCurNum,this.comp.bloodMaxNum);
               this.countProp(3,this.comp.hpGLvl,this.comp.bloodCurNum);
               break;
            case 4:
               if(param2 == 1)
               {
                  if(this._dataProxy.dataVO.sawlu == this._dataProxy.dataVO.sawluChange)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.16"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  --this.comp.sawluCurNum;
                  this._dataProxy.dataVO.sawluChange += 1;
               }
               else if(param2 == 2)
               {
                  if(this.judeMaxValue(this.comp.sawluGLvl,this.comp.sawluCurNum,true))
                  {
                     if(this.comp.sawluGLvl == this.comp.sawluNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.sawluChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.sawluNumArr[this.comp.sawluNumArr.length - 1]) - this.comp.sawluCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc7_ += 1;
                  this.comp.sawluCurNum += 1;
                  --this._dataProxy.dataVO.sawluChange;
                  this.bloodChangeB = false;
               }
               else
               {
                  if(this.judeMaxValue(this.comp.sawluGLvl,this.comp.sawluCurNum,true))
                  {
                     if(this.comp.sawluGLvl == this.comp.sawluNumArr.length - 1)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.30"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("ManlyModuleTxt.17"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     return;
                  }
                  if(this._dataProxy.dataVO.sawluChange == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.19"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc3_ = int(this.comp.sawluNumArr[this.comp.sawluNumArr.length - 1]) - this.comp.sawluCurNum;
                  if(_loc3_ <= 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("ManlyModuleTxt.18"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _loc14_ = int(this.comp.sawluNumArr[this.comp.sawluGLvl] - this.comp.sawluCurNum);
                  if(this._dataProxy.dataVO.sawluChange > _loc14_)
                  {
                     this.comp.sawluCurNum += _loc14_;
                     this._dataProxy.dataVO.sawluChange -= _loc14_;
                     this.bloodChangeB = false;
                  }
                  else
                  {
                     this.comp.sawluCurNum += this._dataProxy.dataVO.sawluChange;
                     this._dataProxy.dataVO.sawluChange = 0;
                     this.bloodChangeB = false;
                  }
               }
               this.comp.sawluBarCom.proBar.proValueArr = this.comp.sawluNumArr;
               this.comp.sawluBarCom.proBar.curProLvl = this.comp.sawluGLvl;
               this.comp.sawluBarCom.proBar.updateProgressByVal(this.comp.sawluCurNum,this.comp.sawluMaxNum);
               this.countProp(4,this.comp.sawluGLvl,this.comp.sawluCurNum);
         }
         if(_loc4_ != 0)
         {
            this.curMcArr.push(0);
            this.comp.isAttchange = true;
         }
         if(_loc5_ != 0)
         {
            this.curMcArr.push(1);
            this.comp.isDefchange = true;
         }
         if(_loc6_ != 0)
         {
            this.curMcArr.push(2);
            this.comp.isHpchange = true;
         }
         if(_loc8_ != 0)
         {
            this.curMcArr.push(3);
            this.comp.isTerritorychange = true;
         }
         if(_loc7_ != 0)
         {
            this.curMcArr.push(4);
            this.comp.isSawluchange = true;
         }
         this.comp.changeBtnEnabel(true);
         this.comp.mcPlay(this.curMcArr);
         this.comp.isAttchange = false;
         this.comp.isDefchange = false;
         this.comp.isHpchange = false;
         this.comp.isTerritorychange = false;
         this.comp.isSawluchange = false;
         this.refreshBallNum();
         var _loc9_:int = int((this.comp.attCurNum + this.comp.defCurNum + this.comp.bloodCurNum) * this.comp.configNum * 0.0001);
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            _loc9_ = int((this.comp.attCurNum + this.comp.defCurNum + this.comp.bloodCurNum + this.comp.sawluCurNum) * this.comp.configNum * 0.0001);
         }
         this.comp.manlyNumLb.text = String(_loc9_);
         sendNotification(NoticeConst.REFRESH_PRO_VALUE);
      }
      
      private function countProp(param1:int, param2:int, param3:int) : void
      {
         var attAddProp:int = 0;
         var defAddProp:int = 0;
         var hpAddProp:int = 0;
         var sawluAddProp:int = 0;
         var attId:int = 0;
         var defId:int = 0;
         var hpId:int = 0;
         var sawluId:int = 0;
         var maxValue:int = 0;
         var addValue:int = 0;
         var attStr:String = null;
         var addValue1:int = 0;
         var defStr:String = null;
         var addValue3:int = 0;
         var sawluStr:String = null;
         var addValue2:int = 0;
         var hpStr1:String = null;
         var curAddValue:int = 0;
         var i:int = 0;
         var nowExp:int = 0;
         var attValue:int = 0;
         var attStr3:String = null;
         var defValue:int = 0;
         var defStr1:String = null;
         var sawluValue:int = 0;
         var sawluStr1:String = null;
         var hpValue:int = 0;
         var hpStr:String = null;
         var curType:int = param1;
         var curGrade:int = param2;
         var curValue:int = param3;
         var ob:Object = new Object();
         if(curGrade == 0)
         {
            if(curType == 1)
            {
               attAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("forceModulus")[0]);
               attId = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("forceProperty")[0]);
               addValue = int(curValue * attAddProp / 10000);
               ob[attId] = addValue;
               attStr = this.comp.getProValue(ob);
               this.comp.attProValueLb.text = attStr;
            }
            else if(curType == 2)
            {
               defAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("knowledgeModulus")[0]);
               defId = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("knowledgeProperty")[0]);
               addValue1 = int(curValue * defAddProp / 10000);
               ob[defId] = addValue1;
               defStr = this.comp.getProValue(ob);
               this.comp.defProValueLb.text = defStr;
            }
            else if(curType != 0)
            {
               if(curType == 4)
               {
                  sawluAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("AshuraModulus")[0]);
                  sawluId = int(XmlManager.domineer.children()[0].attribute("addPropertyType"));
                  addValue3 = int(curValue * sawluAddProp / 10000);
                  ob[sawluId] = addValue3;
                  sawluStr = this.comp.getProValue(ob);
                  this.comp.sawluProValueLb.text = sawluStr;
               }
               else
               {
                  hpAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("DomineerModulus")[0]);
                  hpId = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("DomineerProperty")[0]);
                  addValue2 = int(curValue * hpAddProp / 10000);
                  ob[hpId] = addValue2;
                  hpStr1 = this.comp.getProValue(ob);
                  this.comp.hpProValueLb.text = hpStr1;
               }
            }
         }
         else
         {
            curAddValue = 0;
            i = 0;
            while(i < curGrade)
            {
               if(curType == 1)
               {
                  curAddValue += this.attPropMaxValueArr[i];
               }
               else if(curType == 2)
               {
                  curAddValue += this.defPropMaxValueArr[i];
               }
               else if(curType == 4)
               {
                  curAddValue += this.sawluPropMaxValueArr[i];
               }
               else
               {
                  curAddValue += this.hpPropMaxValueArr[i];
               }
               i++;
            }
            nowExp = curValue - this.comp.dominnerNumArr[curGrade - 1];
            if(curType == 4)
            {
               nowExp = curValue - this.comp.sawluNumArr[curGrade - 1];
            }
            if(curType == 1)
            {
               attAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("forceModulus")[0]);
               attId = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("forceProperty")[0]);
               attValue = int((nowExp * attAddProp + curAddValue) / 10000);
               ob[attId] = attValue;
               attStr3 = this.comp.getProValue(ob);
               this.comp.attProValueLb.text = attStr3;
            }
            else if(curType == 2)
            {
               defAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("knowledgeModulus")[0]);
               defId = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("knowledgeProperty")[0]);
               defValue = int((nowExp * defAddProp + curAddValue) / 10000);
               ob[defId] = defValue;
               defStr1 = this.comp.getProValue(ob);
               this.comp.defProValueLb.text = defStr1;
            }
            else if(curType == 4)
            {
               sawluAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("AshuraModulus")[0]);
               sawluId = int(XmlManager.domineer.children()[0].attribute("addPropertyType"));
               sawluValue = int((nowExp * sawluAddProp + curAddValue) / 10000);
               ob[sawluId] = sawluValue;
               sawluStr1 = this.comp.getProValue(ob);
               this.comp.sawluProValueLb.text = sawluStr1;
            }
            else
            {
               hpAddProp = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("DomineerModulus")[0]);
               hpId = int(XmlManager.manlyPropertyXML.children().(@id == curGrade).attribute("DomineerProperty")[0]);
               hpValue = int((nowExp * hpAddProp + curAddValue) / 10000);
               ob[hpId] = hpValue;
               hpStr = this.comp.getProValue(ob);
               this.comp.hpProValueLb.text = hpStr;
            }
         }
      }
      
      private function addValue(param1:int, param2:int) : void
      {
      }
      
      public function get comp() : StrengthenLayerComp
      {
         return viewComponent as StrengthenLayerComp;
      }
   }
}

