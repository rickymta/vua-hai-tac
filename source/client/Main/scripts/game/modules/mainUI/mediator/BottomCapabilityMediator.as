package game.modules.mainUI.mediator
{
   import com.greensock.TweenLite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.Environment;
   import game.behavior.BehaviorManager;
   import game.behavior.effects.FloatBehavior;
   import game.behavior.effects.GlowBehavior;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.user.UserData;
   import game.items.framework.templates.Template_Dress;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.guide.view.GuideArrow;
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.modules.mainUI.view.BottomCapabilityModule;
   import game.modules.mainUI.view.RecruitHeroWin;
   import game.modules.task.model.TeamTools;
   import game.modules.town.MapId;
   import game.modules.user.command.RidePetCommande;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.rooms.RoomsLib;
   import game.xmlParsers.pretigeHero.PrestigeHerosManager;
   import game.xmlParsers.pretigeHero.RecruitHeroData;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class BottomCapabilityMediator extends PirateMediator
   {
      
      public static const NAME:String = "ButtonMediator";
      
      private var isShowArrow:Boolean;
      
      private var arrowDirect:int;
      
      private var histroyBtn:ImgButton;
      
      private var tips:String;
      
      private var noticeButtons:Dictionary;
      
      public function BottomCapabilityMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         ImgButton(param2.personBtn).addEventListener(MouseEvent.CLICK,this.clickPersonBtn_Handler);
         ImgButton(param2.partnerBtn).addEventListener(MouseEvent.CLICK,this.clickPartnerBtn_Handler);
         ImgButton(param2.bagBtn).addEventListener(MouseEvent.CLICK,this.clickBagBtn_Handler);
         ImgButton(param2.studyBtn).addEventListener(MouseEvent.CLICK,this.clickStudyBtn_Handler);
         ImgButton(param2.formationBtn).addEventListener(MouseEvent.CLICK,this.clickFormationBtn_Handler);
         ImgButton(param2.taskBtn).addEventListener(MouseEvent.CLICK,this.clickQuestBtn_Handler);
         ImgButton(param2.teamBtn).addEventListener(MouseEvent.CLICK,this.clickTeamBtn_Handler);
         ImgButton(param2.socialBtn).addEventListener(MouseEvent.CLICK,this.clickSocialBtn_Handler);
         ImgButton(param2.strengthenBtn).addEventListener(MouseEvent.CLICK,this.openStrenghthenPanel_Handler);
         ImgButton(param2.astrolabeBtn).addEventListener(MouseEvent.CLICK,this.openAstrolabePanel_Handler);
         ImgButton(param2.guildBtn).addEventListener(MouseEvent.CLICK,this.openGuildPanel_Handler);
         ImgButton(param2.friendBtn).addEventListener(MouseEvent.CLICK,this.openFriendPanel_Handler);
         ImgButton(param2.rankBtn).addEventListener(MouseEvent.CLICK,this.openRankPanel_Handler);
         ImgButton(param2.onHookBtn).addEventListener(MouseEvent.CLICK,this.clickHookonBtn_Handler);
         ImgButton(param2.stoneBtn).addEventListener(MouseEvent.CLICK,this.clickStoneBtn_Handler);
         ImgButton(param2.petBtn).addEventListener(MouseEvent.CLICK,this.clickPetBtn_Handler);
         ImgButton(param2.spiritBtn).addEventListener(MouseEvent.CLICK,this.clickSpiritBtn_Handler);
         Button(param2.battleTestBtn).addEventListener(MouseEvent.CLICK,this.clickbattleTestBtn_Handler);
         BottomCapabilityModule(param2).showHandler = this.showHandler;
         BottomCapabilityModule(param2).hideHandler = this.hideHandler;
      }
      
      private function clickRideHouseBtn_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_GET_RIDE_INFO);
      }
      
      private function clickPetBtn_Handler(param1:MouseEvent) : void
      {
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         GameScene.enterScene(GameScene.PETFARM);
      }
      
      private function openAstrolabePanel_Handler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_ASTROLABE);
      }
      
      private function clickStoneBtn_Handler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_GEMINLAY);
      }
      
      private function clickSpiritBtn_Handler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.SPIRIT_FOREST);
      }
      
      private function showOpenEnumEffect(param1:ImgButton) : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         this.histroyBtn = param1;
         BottomCapabilityModule(viewComponent).showButton(param1,this.tweenOverHandler);
      }
      
      private function tweenOverHandler(param1:ImgButton) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1 == viewComponent.onHookBtn)
         {
            BehaviorManager.getInstance().removeBehavior(FloatBehavior,viewComponent.onHookBtn);
            BehaviorManager.getInstance().removeBehavior(GlowBehavior,viewComponent.onHookBtn);
            BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,viewComponent.onHookBtn,0.5,0,5);
            BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,viewComponent.onHookBtn,{
               "duration":0.5,
               "strength":1.5,
               "color":9561600
            });
         }
         if(!this.isShowArrow)
         {
            return;
         }
         if(this.arrowDirect == GuideArrow.RIGHT)
         {
            _loc2_ = param1.x + (param1.parent ? param1.parent.x : -130);
            _loc3_ = (param1.parent ? param1.parent.y : -130) - param1.height / 2;
         }
         else if(Boolean(param1.parent) && param1.parent != viewComponent.childSp)
         {
            _loc2_ = param1.x + param1.parent.x + param1.width / 2;
            _loc3_ = param1.parent.y - param1.height - 5;
         }
         else
         {
            _loc2_ = -viewComponent.childSp.x + param1.x + param1.width / 2;
            _loc3_ = -130 - param1.height / 2;
         }
         sendNotification(NoticeConst.GUIDE_ARROW,[this.arrowDirect,viewComponent,this.tips,[_loc2_,_loc3_]]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               BottomCapabilityModule(viewComponent).x = Core.stgW;
               BottomCapabilityModule(viewComponent).y = Core.stgH;
               break;
            case NoticeConst.OPENSTEP_PLAY:
               this.showButton(param1.getBody().stepid);
               this.isShowArrow = param1.getBody().isArrow;
               break;
            case NoticeConst.GUIDE_HIDE_BUTTON_NOTICE:
               sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
               break;
            case NoticeConst.GUIDE_SHOWARROW:
               sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
               if(param1.getBody() == OpenSwitchEnum.step4)
               {
                  if(viewComponent.formationBtn.parent)
                  {
                     this.histroyBtn = viewComponent.formationBtn;
                     _loc2_ = viewComponent.formationBtn.x + viewComponent.formationBtn.parent.x + viewComponent.formationBtn.width / 2;
                     _loc3_ = viewComponent.formationBtn.parent.y - viewComponent.formationBtn.height - 5;
                     sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,viewComponent,Globalization.getString("ui.6"),[_loc2_,_loc3_]]);
                  }
               }
               else if(param1.getBody() == OpenSwitchEnum.step1)
               {
                  if(viewComponent.partnerBtn.parent)
                  {
                     this.histroyBtn = viewComponent.partnerBtn;
                     _loc2_ = viewComponent.partnerBtn.x + viewComponent.partnerBtn.parent.x + viewComponent.partnerBtn.width / 2;
                     _loc3_ = viewComponent.partnerBtn.parent.y - viewComponent.partnerBtn.height - 5;
                     sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,viewComponent,Globalization.getString("ui.4"),[_loc2_,_loc3_]]);
                  }
               }
               else if(param1.getBody() == OpenSwitchEnum.step55)
               {
                  if(viewComponent.petBtn.parent)
                  {
                     this.histroyBtn = viewComponent.petBtn;
                     _loc2_ = viewComponent.petBtn.x + viewComponent.petBtn.parent.x + viewComponent.petBtn.width / 2;
                     _loc3_ = viewComponent.petBtn.parent.y - viewComponent.petBtn.height - 5;
                     sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,viewComponent,Globalization.getString("guide.8"),[_loc2_,_loc3_]]);
                  }
               }
               break;
            case NoticeConst.NEW_TECH:
               BehaviorManager.getInstance().removeBehavior(FloatBehavior,viewComponent.studyBtn);
               BehaviorManager.getInstance().removeBehavior(GlowBehavior,viewComponent.studyBtn);
               BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,viewComponent.studyBtn,0.5,0,5);
               BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,viewComponent.studyBtn,{
                  "duration":0.5,
                  "strength":1.5,
                  "color":9561600
               });
               break;
            case NoticeConst.NEW_FORMATION:
               BehaviorManager.getInstance().removeBehavior(FloatBehavior,viewComponent.formationBtn);
               BehaviorManager.getInstance().removeBehavior(GlowBehavior,viewComponent.formationBtn);
               BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,viewComponent.formationBtn,0.5,0,5);
               BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,viewComponent.formationBtn,{
                  "duration":0.5,
                  "strength":1.5,
                  "color":9561600
               });
               break;
            case NoticeConst.PRACTICE_BALL_FULL:
               BehaviorManager.getInstance().removeBehavior(FloatBehavior,viewComponent.onHookBtn);
               BehaviorManager.getInstance().removeBehavior(GlowBehavior,viewComponent.onHookBtn);
               BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,viewComponent.onHookBtn,0.5,0,5);
               BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,viewComponent.onHookBtn,{
                  "duration":0.5,
                  "strength":1.5,
                  "color":9561600
               });
               break;
            case NoticeConst.PRACTICE_GET_EXP:
               BehaviorManager.getInstance().removeBehavior(FloatBehavior,viewComponent.onHookBtn);
               BehaviorManager.getInstance().removeBehavior(GlowBehavior,viewComponent.onHookBtn);
               break;
            case NoticeConst.CHANGE_ELITECOPY:
               switch(GameScene.getCurrentScene())
               {
                  case GameScene.SAILBOAT:
                     if(this.noticeButtons)
                     {
                        if(this.noticeButtons[1])
                        {
                           this.noticeButtons[1].visible = false;
                        }
                        if(this.noticeButtons[2])
                        {
                           this.noticeButtons[2].visible = false;
                        }
                        if(this.noticeButtons[3])
                        {
                           this.noticeButtons[3].visible = false;
                        }
                        if(this.noticeButtons[4])
                        {
                           this.deleNoticeBtn(this.noticeButtons,this.noticeButtons[4],4);
                        }
                     }
                     break;
                  case GameScene.GAMEARENA:
                     if(this.noticeButtons)
                     {
                        if(this.noticeButtons[1])
                        {
                           this.deleNoticeBtn(this.noticeButtons,this.noticeButtons[1],1);
                        }
                        if(this.noticeButtons[2])
                        {
                           this.noticeButtons[2].visible = false;
                        }
                        if(this.noticeButtons[3])
                        {
                           this.noticeButtons[3].visible = false;
                        }
                        if(this.noticeButtons[4])
                        {
                           this.noticeButtons[4].visible = false;
                        }
                     }
                     break;
                  case GameScene.ALLBLUE:
                     if(this.noticeButtons)
                     {
                        if(this.noticeButtons[2])
                        {
                           this.deleNoticeBtn(this.noticeButtons,this.noticeButtons[2],2);
                        }
                     }
                     break;
                  case GameScene.RESAREA:
                  case GameScene.PORT:
                  case GameScene.COPY:
                  case GameScene.CLUB:
                  case GameScene.ELITECOPY:
                  case GameScene.WORLDBOSS:
                  case GameScene.HEROCOPY:
                     if(this.noticeButtons)
                     {
                        if(this.noticeButtons[1])
                        {
                           this.noticeButtons[1].visible = false;
                        }
                        if(this.noticeButtons[2])
                        {
                           this.noticeButtons[2].visible = false;
                        }
                        if(this.noticeButtons[3])
                        {
                           this.noticeButtons[3].visible = false;
                        }
                        if(this.noticeButtons[4])
                        {
                           this.noticeButtons[4].visible = false;
                        }
                     }
               }
               break;
            case NoticeConst.SHOW_CANRECURITHERO:
               this.showCanRecuritHero(int(param1.getBody()));
               break;
            case NoticeConst.NOTICE_INFOTIP:
               this.addNoticeBtns(int(param1.getBody()));
               BottomCapabilityModule(viewComponent).showNoticeButtons(this.noticeButtons);
               break;
            case NoticeConst.TOWN_IN:
               if(GameScene.getCurrentScene() == GameScene.TOWN)
               {
                  BottomCapabilityModule(viewComponent).showNoticeButtons(this.noticeButtons);
                  BottomCapabilityModule(viewComponent).showSpiritAwardTip();
               }
               break;
            case NoticeConst.CS_ADD_UNREAD_MAIL:
               if(param1.getBody() != null)
               {
                  _loc4_ = int(param1.getBody().num);
                  BottomCapabilityModule(viewComponent).showUnreadMail(_loc4_);
                  this.addNoticeBtns(int(param1.getBody().type));
               }
               break;
            case NoticeConst.ADD_SAILBOAT:
               if(MainData.getInstance().groupData.roleModle.level >= 30)
               {
                  this.addNoticeBtns(int(param1.getBody()));
                  BottomCapabilityModule(viewComponent).showNoticeButtons(this.noticeButtons);
               }
               break;
            case NoticeConst.CS_PETCALL_INFORM:
               BottomCapabilityModule(viewComponent).showPetTip();
               break;
            case NoticeConst.TO_ADD_INTEGRALBACK_ICON:
               this.addNoticeBtns(int(param1.getBody()));
               BottomCapabilityModule(viewComponent).showNoticeButtons(this.noticeButtons);
         }
      }
      
      private function deleNoticeBtn(param1:Dictionary, param2:ImgButton, param3:int) : void
      {
         var _loc4_:ImgButton = param2;
         _loc4_.unSetToolTip();
         _loc4_.parent && _loc4_.parent.removeChild(_loc4_);
         delete param1[param3];
      }
      
      private function addNoticeBtns(param1:int) : void
      {
         var _loc2_:ImgButton = null;
         this.noticeButtons = this.noticeButtons || new Dictionary();
         if(!this.noticeButtons[param1])
         {
            switch(param1)
            {
               case NoticeInfoLib.BATTLEAREA:
                  _loc2_ = new ImgButton(UIManager.getMultiUISkin("notice_battle"));
                  break;
               case NoticeInfoLib.ALLBLUE_FISH:
                  _loc2_ = new ImgButton(UIManager.getMultiUISkin("notice_fish"));
                  break;
               case NoticeInfoLib.UNREAD_MAIL:
                  _loc2_ = new ImgButton(UIManager.getMultiUISkin("notice_mail"));
                  break;
               case NoticeInfoLib.UPGRAD_BOAT:
                  _loc2_ = new ImgButton(UIManager.getMultiUISkin("notice_boat"));
                  break;
               case NoticeInfoLib.INTEGRAL_BACK:
                  _loc2_ = new ImgButton(UIManager.getMultiUISkin("notice_intergralBack"));
                  break;
               default:
                  _loc2_ = new ImgButton(UIManager.getMultiUISkin("notice_battle"));
            }
            _loc2_.name = param1.toString();
            _loc2_.setToolTip(this.getTips(param1));
            _loc2_.addEventListener(MouseEvent.CLICK,this.clickHandler);
            this.noticeButtons[param1] = _loc2_;
            if(_loc2_.name == String(3))
            {
               _loc2_.addChild(BottomCapabilityModule(viewComponent).bgSkin);
               _loc2_.addChild(BottomCapabilityModule(viewComponent).unReadMailLbl);
            }
         }
      }
      
      private function getTips(param1:int) : String
      {
         switch(param1)
         {
            case NoticeInfoLib.BATTLEAREA:
               return Globalization.getString("ui.46");
            case NoticeInfoLib.ALLBLUE_FISH:
               return Globalization.getString("ui.60");
            case NoticeInfoLib.UNREAD_MAIL:
               return Globalization.getString("ui.65");
            case NoticeInfoLib.UPGRAD_BOAT:
               return Globalization.getString("ui.66");
            case NoticeInfoLib.INTEGRAL_BACK:
               return Globalization.getString("integralBackModule.6");
            default:
               return "";
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.currentTarget as ImgButton;
         _loc2_.unSetToolTip();
         delete this.noticeButtons[int(_loc2_.name)];
         _loc2_.dispose();
         _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
         if(_loc2_.name == "4")
         {
            GameScene.enterScene(GameScene.SAILBOAT);
         }
         else if(_loc2_.name == "5")
         {
            if(ModuleManager.instance.chkModuleIsOpen(ModuleName.INTEGRAL_BACK_MODULE))
            {
               return;
            }
            openModule(ModuleName.INTEGRAL_BACK_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.NOTICE_IMG_CLICK,_loc2_.name);
         }
      }
      
      private function showCanRecuritHero(param1:int) : void
      {
         var heroId:int;
         var needHeroLvl:int;
         var win:RecruitHeroWin = null;
         var htid:int = param1;
         if(htid == 10021 || htid == 10022 || htid == 10023)
         {
            return;
         }
         if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step18))
         {
            return;
         }
         heroId = htid;
         needHeroLvl = int(XmlManager.prestigeHerosConf.children().(@htid == heroId).attribute("level"));
         if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= needHeroLvl)
         {
            if(PopUpCenter.containsWin(ModuleName.MODULE_SHOWRECRUITHEROWIN))
            {
               win = PopUpCenter.getWinByName(ModuleName.MODULE_SHOWRECRUITHEROWIN) as RecruitHeroWin;
            }
            else
            {
               win = new RecruitHeroWin();
            }
            win.setData(htid,MainData.getInstance().userData.uname,GlobalDataManager.instance.heroInfo.mapid);
            win.y = Core.stgH - 85 - win.height;
            win.x = Core.stgW - 50 - win.width;
            PopUpCenter.addPopUp(ModuleName.MODULE_SHOWRECRUITHEROWIN,win);
            TweenLite.from(win,1,{"y":Core.stgH});
         }
      }
      
      public function showButton(param1:int) : void
      {
         switch(param1)
         {
            case OpenSwitchEnum.step8:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.1");
               BottomCapabilityModule(viewComponent).moveButton(BottomCapabilityModule(viewComponent).friendBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step22:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.2");
               BottomCapabilityModule(viewComponent).moveButton(BottomCapabilityModule(viewComponent).guildBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step12:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.3");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).studyBtn);
               break;
            case OpenSwitchEnum.step16:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.55");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).petBtn);
               break;
            case OpenSwitchEnum.step1:
               this.arrowDirect = GuideArrow.RIGHT;
               this.tips = Globalization.getString("ui.4");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).partnerBtn);
               break;
            case OpenSwitchEnum.step2:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.5");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).strengthenBtn);
               break;
            case OpenSwitchEnum.step40:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.52");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).astrolabeBtn);
               break;
            case OpenSwitchEnum.step4:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.6");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).formationBtn);
               break;
            case OpenSwitchEnum.step14:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.7");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).onHookBtn);
               break;
            case OpenSwitchEnum.step20:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.8");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).teamBtn);
               break;
            case OpenSwitchEnum.step25:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("ui.9");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).stoneBtn);
               break;
            case OpenSwitchEnum.step63:
               this.arrowDirect = GuideArrow.DOWN;
               this.tips = Globalization.getString("spirit.2");
               this.showOpenEnumEffect(BottomCapabilityModule(viewComponent).spiritBtn);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.OPENSTEP_PLAY,NoticeConst.GUIDE_HIDE_BUTTON_NOTICE,NoticeConst.GUIDE_SHOWARROW,NoticeConst.NEW_TECH,NoticeConst.NEW_FORMATION,NoticeConst.PRACTICE_BALL_FULL,NoticeConst.PRACTICE_GET_EXP,NoticeConst.CHANGE_ELITECOPY,NoticeConst.SHOW_CANRECURITHERO,NoticeConst.NOTICE_INFOTIP,NoticeConst.TOWN_IN,NoticeConst.CS_ADD_UNREAD_MAIL,NoticeConst.ADD_SAILBOAT,NoticeConst.CS_PETCALL_INFORM,NoticeConst.TO_ADD_INTEGRALBACK_ICON];
      }
      
      private function hideHandler() : void
      {
         var _loc1_:Dictionary = null;
         if(GameScene.getCurrentScene() == GameScene.TOWN)
         {
            if(this.noticeButtons)
            {
               _loc1_ = this.noticeButtons;
               if(this.noticeButtons[1])
               {
                  this.noticeButtons[1].visible = true;
               }
               if(this.noticeButtons[2])
               {
                  this.noticeButtons[2].visible = true;
               }
               if(this.noticeButtons[3])
               {
                  this.noticeButtons[3].visible = true;
               }
               if(this.noticeButtons[4])
               {
                  this.noticeButtons[4].visible = true;
               }
            }
            else
            {
               this.noticeButtons && BottomCapabilityModule(viewComponent).clearNoticeButtons(this.noticeButtons);
            }
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_RIDE_INFO,RidePetCommande);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         MainData.getInstance().groupData.roleModle.unBindSetter("exp",this.changeExpHandler);
         MainData.getInstance().groupData.roleModle.unBindSetter("level",this.changeExpHandler);
         MainData.getInstance().userData.unBindSetter("prestige_num",this.changePretigeHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         MainData.getInstance().groupData.roleModle.bindSetter("exp",this.changeExpHandler);
         MainData.getInstance().groupData.roleModle.bindSetter("level",this.changeExpHandler);
         MainData.getInstance().userData.bindSetter("prestige_num",this.changePretigeHandler);
         MainData.getInstance().bagData.bindSetter("currentGridItem",this.bagDataChangeHandler);
         BottomCapabilityModule(viewComponent).showButtons(this.getOpenMenu());
         this.bagDataChangeHandler(new Object());
         if(GameScene.getCurrentScene() == GameScene.TOWN)
         {
            BottomCapabilityModule(viewComponent).showNoticeButtons(this.noticeButtons);
         }
      }
      
      private function changePretigeHandler(param1:Object) : void
      {
         if(MapId.curMapId == 0)
         {
            return;
         }
         var _loc2_:UserData = MainData.getInstance().userData;
         var _loc3_:RecruitHeroData = this.getLastCanRecuritHero(_loc2_.group_id,int(param1));
         if(Boolean(_loc3_) && !_loc3_.notice)
         {
            this.showCanRecuritHero(_loc3_.htid);
            _loc3_.notice = true;
         }
      }
      
      private function getLastCanRecuritHero(param1:int, param2:int) : RecruitHeroData
      {
         var _loc6_:RecruitHeroData = null;
         var _loc8_:RecruitHeroData = null;
         var _loc3_:Array = PrestigeHerosManager.getHeros();
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            _loc8_ = _loc3_[_loc7_];
            if(!MainData.getInstance().heroSoulTransferData.isHeroTransfered(_loc8_.htid))
            {
               if(int(_loc8_.needPretige) <= param2 && !MainData.getInstance().tavernData.hasHero(_loc8_.htid) && !MainData.getInstance().groupData.indexHeroByHtid(_loc8_.htid))
               {
                  _loc5_++;
                  _loc6_ = _loc8_;
                  if(_loc5_ == 4)
                  {
                     break;
                  }
               }
            }
            _loc7_++;
         }
         return _loc6_;
      }
      
      private function bagDataChangeHandler(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Object = null;
         if(param1 == null)
         {
            return;
         }
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() == 0)
         {
            BottomCapabilityModule(viewComponent).showBagFull();
         }
         else
         {
            BottomCapabilityModule(viewComponent).hideBagFull();
         }
         for(_loc2_ in param1)
         {
            _loc3_ = new Object();
            _loc3_ = param1[_loc2_];
            if(_loc3_[1] != null && _loc3_[1].template is Template_Dress)
            {
               MainData.getInstance().fashionRoomData.updataNum();
            }
         }
      }
      
      private function getOpenMenu() : Array
      {
         var _loc1_:Array = [];
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step1))
         {
            _loc1_.push(viewComponent.partnerBtn);
         }
         if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.PET_ROOM))
         {
            _loc1_.push(viewComponent.petBtn);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step63))
         {
            _loc1_.push(viewComponent.spiritBtn);
         }
         _loc1_.push(viewComponent.bagBtn);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step4))
         {
            _loc1_.push(viewComponent.formationBtn);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step25))
         {
            _loc1_.push(viewComponent.stoneBtn);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step2))
         {
            _loc1_.push(viewComponent.strengthenBtn);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step40))
         {
            _loc1_.push(viewComponent.astrolabeBtn);
         }
         if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.STUDY_ROOM))
         {
            _loc1_.push(viewComponent.studyBtn);
         }
         _loc1_.push(viewComponent.socialBtn);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step20))
         {
            _loc1_.push(viewComponent.teamBtn);
         }
         _loc1_.push(viewComponent.personBtn);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step14))
         {
            _loc1_.push(viewComponent.onHookBtn);
         }
         return _loc1_;
      }
      
      public function getBagPoint() : Point
      {
         var _loc1_:Point = new Point(viewComponent.bagBtn.x,viewComponent.bagBtn.y);
         return viewComponent.bagBtn.parent.localToGlobal(_loc1_);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData,MainData.getInstance().openSwitchData,MainData.getInstance().shipData,MainData.getInstance().friendData,MainData.getInstance().tavernData,MainData.getInstance().heroSoulTransferData];
      }
      
      private function changeExpHandler(param1:int) : void
      {
         var _loc2_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc3_:int = MainData.getInstance().groupData.roleModle.exp;
         var _loc4_:int = MainData.getInstance().groupData.roleModle.htid;
         var _loc5_:int = UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(_loc4_),_loc2_ + 1);
         if(_loc2_ >= Environment.USER_MAX_LEVEL)
         {
            BottomCapabilityModule(viewComponent).updateExpProgress(100,_loc3_,true);
         }
         else
         {
            BottomCapabilityModule(viewComponent).updateExpProgress(_loc5_,_loc3_);
         }
      }
      
      private function clickbattleTestBtn_Handler(param1:MouseEvent) : void
      {
         this.sendNotification(NoticeConst.ENTER_BATTLE);
      }
      
      private function clickHookonBtn_Handler(param1:MouseEvent) : void
      {
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         if(PopUpCenter.containsWin(ModuleName.module_UserHookon))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserHookon,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserHookon,ModuleParams.act_Open));
         }
      }
      
      private function clickSocialBtn_Handler(param1:MouseEvent) : void
      {
         var _loc6_:Array = null;
         var _loc7_:Date = null;
         var _loc8_:Number = NaN;
         param1.stopImmediatePropagation();
         var _loc2_:Number = param1.currentTarget.x + param1.currentTarget.width / 2;
         var _loc3_:Array = [];
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step8))
         {
            _loc3_.push(viewComponent.friendBtn);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step22))
         {
            _loc3_.push(viewComponent.guildBtn);
         }
         _loc3_.push(viewComponent.taskBtn);
         _loc3_.push(viewComponent.rankBtn);
         var _loc4_:Boolean = MainData.getInstance().groupData.roleModle.level >= Config.OPEN_RANK_LEVEL;
         var _loc5_:Boolean = false;
         if(Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            _loc6_ = Environment.loadingParams.openDateTime.toString().split("-");
            _loc7_ = new Date(_loc6_[0],_loc6_[1] - 1,_loc6_[2],_loc6_[3],_loc6_[4],_loc6_[5]);
            _loc8_ = TimeManager.getInstance().getTime();
            if(_loc8_ - _loc7_.time >= 24 * 3600 * 1000)
            {
               _loc5_ = true;
            }
         }
         else
         {
            _loc5_ = true;
         }
         if(_loc4_ || _loc5_)
         {
            ImgButton(viewComponent.rankBtn).unSetToolTip();
         }
         else
         {
            ImgButton(viewComponent.rankBtn).setToolTip(Globalization.getString("button.14"));
         }
         BottomCapabilityModule(viewComponent).showSocialChildSp(_loc3_,_loc2_,param1.currentTarget.y);
      }
      
      private function openRankPanel_Handler(param1:MouseEvent) : void
      {
         var levelEnter:Boolean = false;
         var openDayEnter:Boolean = false;
         var arr:Array = null;
         var openDt:Date = null;
         var now:Number = NaN;
         var point:Point = null;
         var event:MouseEvent = param1;
         var openRank:Function = function():void
         {
            if(PopUpCenter.containsWin(ModuleName.MODULE_RANK))
            {
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_RANK,ModuleParams.act_Close));
            }
            else
            {
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_RANK,ModuleParams.act_Open,null,true));
            }
            BottomCapabilityModule(viewComponent).hideChildMenu();
         };
         if(Environment.loadingParams.hasOwnProperty("rankLevel"))
         {
            openRank();
         }
         else
         {
            levelEnter = MainData.getInstance().groupData.roleModle.level >= Config.OPEN_RANK_LEVEL;
            openDayEnter = false;
            if(Environment.loadingParams.hasOwnProperty("openDateTime"))
            {
               arr = Environment.loadingParams.openDateTime.toString().split("-");
               openDt = new Date(arr[0],arr[1] - 1,arr[2],arr[3],arr[4],arr[5]);
               now = TimeManager.getInstance().getTime();
               if(now - openDt.time >= 24 * 3600 * 1000)
               {
                  openDayEnter = true;
               }
            }
            else
            {
               openDayEnter = true;
            }
            if(levelEnter || openDayEnter)
            {
               openRank();
            }
            else
            {
               point = ImgButton(viewComponent.rankBtn).localToGlobal(new Point(-30,-30));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("button.14"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px,
                  "point":point
               });
            }
         }
      }
      
      private function openFriendPanel_Handler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(ModuleName.module_FriendModule))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_FriendModule,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_FriendModule,ModuleParams.act_Open,null,true));
         }
         BottomCapabilityModule(viewComponent).hideChildMenu();
      }
      
      private function openGuildPanel_Handler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(ModuleName.module_Union))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Union,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Union,ModuleParams.act_Open,null,true));
         }
         BottomCapabilityModule(viewComponent).hideChildMenu();
      }
      
      private function clickTeamBtn_Handler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         if(PopUpCenter.containsWin(ModuleName.module_CopyLegionChoose))
         {
            _loc2_ = new ModuleParams(ModuleName.module_CopyLegionChoose,ModuleParams.act_Close);
            _loc2_.isCenter = true;
            _loc2_.data = "copyTeam";
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
         else
         {
            if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
            {
               facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
               return;
            }
            if(TeamTools.isMopup())
            {
               return;
            }
            _loc2_ = new ModuleParams(ModuleName.module_CopyLegionChoose,ModuleParams.act_Open);
            _loc2_.isCenter = true;
            _loc2_.data = "copyTeam";
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
      
      private function clickQuestBtn_Handler(param1:MouseEvent) : void
      {
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         openModule(ModuleName.module_TaskWin);
         BottomCapabilityModule(viewComponent).hideChildMenu();
      }
      
      private function clickBagBtn_Handler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_backPack);
      }
      
      private function clickFormationBtn_Handler(param1:MouseEvent) : void
      {
         BehaviorManager.getInstance().removeBehavior(FloatBehavior,viewComponent.formationBtn);
         BehaviorManager.getInstance().removeBehavior(GlowBehavior,viewComponent.formationBtn);
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         if(PopUpCenter.containsWin(ModuleName.module_Formation))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function clickStudyBtn_Handler(param1:MouseEvent) : void
      {
         BehaviorManager.getInstance().removeBehavior(FloatBehavior,viewComponent.studyBtn);
         BehaviorManager.getInstance().removeBehavior(GlowBehavior,viewComponent.studyBtn);
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         if(PopUpCenter.containsWin(ModuleName.module_ResearchWin))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_ResearchWin,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_ResearchWin,0,null,true));
         }
      }
      
      private function openStrenghthenPanel_Handler(param1:MouseEvent) : void
      {
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         if(PopUpCenter.containsWin(ModuleName.module_Strengthen))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Strengthen,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Strengthen,ModuleParams.act_Open));
         }
      }
      
      private function clickPartnerBtn_Handler(param1:MouseEvent) : void
      {
         if(this.histroyBtn == param1.currentTarget)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      private function clickPersonBtn_Handler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         if(PopUpCenter.containsWin(ModuleName.module_UserPanel))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserPanel,ModuleParams.act_Close));
         }
         else
         {
            _loc2_ = new ModuleParams(ModuleName.module_UserPanel,ModuleParams.act_Open);
            _loc2_.isCenter = true;
            _loc2_.isModel = false;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
   }
}

