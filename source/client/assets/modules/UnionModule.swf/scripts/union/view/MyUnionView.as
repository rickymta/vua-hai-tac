package union.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.guildClub.view.DonateWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mmo.ui.event.ListEvent;
   import mmo.utils.Guid;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import union.view.component.InputPasswordWin;
   import union.view.component.ResetPasswordWin;
   import union.view.component.ScoreTipsWin;
   import union.view.component.UnionMemberItem;
   import union.view.component.UnionMenuType;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MyUnionView extends UISprite
   {
      
      private var unionTitleInfo:UnionTitle;
      
      private var contriSumTF:Label;
      
      private var quitBtn:Button;
      
      private var pageNavigator:PageNavigatorEnhance;
      
      private var placardBtn:Button;
      
      private var declarationBtn:Button;
      
      private var emblemBtn:Button;
      
      private var addMemberBtn:Button;
      
      private var donateBtn:Button;
      
      private var resetpasswordBtn:Button;
      
      private var jifenBtn:Button;
      
      private var setPartyBtn:Button;
      
      private var memberList:Array;
      
      private var maxPagePlayer:int = 8;
      
      private var btnY:int = 120;
      
      private var btnheiht:int = 30;
      
      private var unionNameChangeBtn:ImgButton;
      
      private var upDataProclamation:UpDataProclamation;
      
      private var proclamation:UpDataProclamation;
      
      private var donateWindow:DonateWindow;
      
      private var emblemWindow:EmblemWindow;
      
      private var password:String;
      
      private var isRank:Boolean = true;
      
      private var selectedItem:UnionMemberItem;
      
      private var post:String;
      
      private var slogan:String;
      
      private var gold_member_num:int;
      
      private var maxMember:int = 0;
      
      private var member:int = 0;
      
      private var buyList:Array = [500,700,900,1100,1300];
      
      private var president_uid:int;
      
      private var currentPageData:Array;
      
      private var memberCount:int;
      
      private var rank:int;
      
      private var addMenber:int = 10;
      
      private var officialList:Array = [Globalization.zongduizhang,Globalization.jingyingduizhang,Globalization.fenquduizhang,Globalization.xiaoduizhang,Globalization.zhengshihaizei,Globalization.jianxihaizei];
      
      private var officialColorList:Array = ["#d119ff","#fe587b","#fff332","#32e9ff","#25de25","#FFFFFF"];
      
      private var unionOff:Array = ["",Globalization.huizhang,Globalization.fuhuizhang];
      
      private var position:int = 0;
      
      private var canDonate:Boolean = false;
      
      public function MyUnionView()
      {
         var _loc2_:UnionMemberItem = null;
         var _loc21_:UISkin = null;
         super();
         this.unionTitleInfo = new UnionTitle(true);
         this.unionTitleInfo.y = 0;
         this.unionTitleInfo.x = -2;
         this.addChild(this.unionTitleInfo);
         this.unionNameChangeBtn = new ImgButton(UIManager.getMultiUISkin("unionNameChangeBtn"));
         this.unionNameChangeBtn.x = 290;
         this.unionNameChangeBtn.y = 17;
         addChild(this.unionNameChangeBtn);
         this.unionNameChangeBtn.visible = false;
         this.unionNameChangeBtn.addEventListener(MouseEvent.CLICK,this.unionNameChangeHandler);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 520;
         _loc1_.height = 245;
         _loc1_.x = 10;
         _loc1_.y = 164;
         this.addChild(_loc1_);
         this.memberList = [];
         var _loc3_:int = 20;
         var _loc4_:int = 189;
         var _loc5_:int = 0;
         while(_loc5_ < this.maxPagePlayer)
         {
            _loc21_ = UIManager.getUISkin("text_bg");
            _loc21_.x = _loc3_;
            _loc21_.y = _loc4_;
            _loc21_.width = 500;
            this.addChild(_loc21_);
            _loc2_ = new UnionMemberItem();
            _loc2_.x = _loc3_;
            _loc2_.y = _loc4_;
            _loc4_ += 24;
            addChild(_loc2_);
            this.memberList.push(_loc2_);
            _loc2_.visible = false;
            _loc5_ += 1;
         }
         var _loc6_:Label = new Label(Globalization.gongxianpaiming,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 25;
         _loc6_.y = 170;
         addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("split_vertical");
         _loc7_.height = 210;
         _loc7_.x = 79;
         _loc7_.y = 169;
         this.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.jingjipaiming,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 83;
         _loc8_.y = 170;
         addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("split_vertical");
         _loc9_.height = 210;
         _loc9_.x = 135;
         _loc9_.y = 169;
         this.addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.chengyuanmingcheng,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 162;
         _loc10_.y = 170;
         addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("split_vertical");
         _loc11_.height = 210;
         _loc11_.x = 241;
         _loc11_.y = 169;
         this.addChild(_loc11_);
         var _loc12_:Label = new Label(Globalization.dengji,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc12_.x = 246;
         _loc12_.y = 170;
         addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("split_vertical");
         _loc13_.height = 210;
         _loc13_.x = 281;
         _loc13_.y = 169;
         this.addChild(_loc13_);
         var _loc14_:Label = new Label(Globalization.gongxianzhi,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc14_.x = 304;
         _loc14_.y = 170;
         addChild(_loc14_);
         var _loc15_:UISkin = UIManager.getUISkin("split_vertical");
         _loc15_.height = 210;
         _loc15_.x = 370;
         _loc15_.y = 169;
         this.addChild(_loc15_);
         var _loc16_:Label = new Label(Globalization.zhiwei,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc16_.x = 384;
         _loc16_.y = 170;
         addChild(_loc16_);
         var _loc17_:UISkin = UIManager.getUISkin("split_vertical");
         _loc17_.height = 210;
         _loc17_.x = 425;
         _loc17_.y = 169;
         this.addChild(_loc17_);
         var _loc18_:Label = new Label(Globalization.dangqianzhuangtai,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc18_.x = 450;
         _loc18_.y = 170;
         addChild(_loc18_);
         var _loc19_:UISkin = UIManager.getUISkin("level_bg2");
         _loc19_.x = 333;
         _loc19_.y = 415;
         _loc19_.width = 193;
         addChild(_loc19_);
         var _loc20_:Label = new Label(Globalization.benzhoujifenzong,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc20_.x = 335;
         _loc20_.y = 415;
         addChild(_loc20_);
         this.contriSumTF = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.contriSumTF.x = 435;
         this.contriSumTF.y = 415;
         this.contriSumTF.width = 80;
         this.contriSumTF.height = 20;
         addChild(this.contriSumTF);
         this.quitBtn = new Button(Globalization.tuichugonghui,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.quitBtn.x = 555;
         this.quitBtn.y = 413;
         this.quitBtn.setTextOffset(0,-2);
         addChild(this.quitBtn);
         this.jifenBtn = new Button(ResourceManager.getInstance().getString("Globalization","union.119"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.jifenBtn.x = 20;
         this.jifenBtn.y = 413;
         this.jifenBtn.setTextOffset(0,-2);
         addChild(this.jifenBtn);
         this.pageNavigator = new PageNavigatorEnhance();
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         this.pageNavigator.x = 230;
         this.pageNavigator.y = 380;
         addChild(this.pageNavigator);
         this.placardBtn = new Button(Globalization.fabugonggao,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.placardBtn.x = 555;
         this.placardBtn.setTextOffset(0,-2);
         addChild(this.placardBtn);
         this.declarationBtn = new Button(Globalization.fabuxuanyan,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.declarationBtn.x = 555;
         this.declarationBtn.setTextOffset(0,-2);
         addChild(this.declarationBtn);
         this.emblemBtn = new Button(Globalization.huihui,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.emblemBtn.x = 555;
         this.emblemBtn.setTextOffset(0,-2);
         addChild(this.emblemBtn);
         this.addMemberBtn = new Button(Globalization.zengjiarenshu,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.addMemberBtn.x = 555;
         this.addMemberBtn.setTextOffset(0,-2);
         addChild(this.addMemberBtn);
         this.donateBtn = new Button(Globalization.jinbijuanxian,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.donateBtn.x = 555;
         this.donateBtn.setTextOffset(0,-2);
         addChild(this.donateBtn);
         this.resetpasswordBtn = new Button(Globalization.getString("union.142"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.resetpasswordBtn.x = 555;
         this.resetpasswordBtn.setTextOffset(0,-2);
         addChild(this.resetpasswordBtn);
         this.setPartyBtn = new Button(Globalization.getString("union.158"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.setPartyBtn.x = 555;
         this.setPartyBtn.setTextOffset(0,-2);
         addChild(this.setPartyBtn);
         this.emblemWindow = new EmblemWindow();
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      private function unionNameChangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = this.unionTitleInfo.unionName;
         var _loc3_:UnionNameChangeWin = new UnionNameChangeWin(_loc2_);
         PopUpCenter.addPopUp(UnionNameChangeWin.NAME,_loc3_,true,true);
      }
      
      private function getPageMember() : void
      {
         if(this.rank > this.maxPagePlayer && this.pageNavigator.currentPage > 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[(this.pageNavigator.currentPage - 1) * this.maxPagePlayer - 1,this.maxPagePlayer]);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[(this.pageNavigator.currentPage - 1) * this.maxPagePlayer,this.maxPagePlayer]);
         }
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         this.getPageMember();
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var wins:ResetPasswordWin = null;
         var m:ModuleParams = null;
         var inputwin:InputPasswordWin = null;
         var position:Point = null;
         var win:ScoreTipsWin = null;
         var event:MouseEvent = param1;
         if(event.target == this.placardBtn)
         {
            if(this.upDataProclamation == null)
            {
               this.upDataProclamation = new UpDataProclamation();
            }
            this.upDataProclamation.setProclamation(this.post);
            PopUpCenter.addPopUp(UpDataProclamation.PLACARD,this.upDataProclamation,true,true);
         }
         else if(event.target == this.declarationBtn)
         {
            if(this.proclamation == null)
            {
               this.proclamation = new UpDataProclamation(true);
            }
            this.proclamation.setProclamation(this.slogan);
            PopUpCenter.addPopUp(UpDataProclamation.DECLARATION,this.proclamation,true,true);
         }
         else if(event.target == this.resetpasswordBtn)
         {
            wins = new ResetPasswordWin(this.resetPassword);
            PopUpCenter.addPopUp(ResetPasswordWin.NAME,wins,true,true);
         }
         else if(event.target == this.addMemberBtn)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.zengjiaqueding,this.buyList[this.gold_member_num],this.maxMember + this.addMenber),this.addMemberOK,null,0,true);
         }
         else if(event.target == this.donateBtn)
         {
            if(this.canDonate)
            {
               m = new ModuleParams(ModuleName.module_GoldDonate);
               m.isCenter = true;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,m);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.330")});
            }
         }
         else if(event.target == this.quitBtn)
         {
            if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
            {
               if(this.position == 1)
               {
                  if(this.memberCount == 1)
                  {
                     inputwin = new InputPasswordWin(function(param1:String):void
                     {
                        password = param1;
                        PopUpCenter.confirmWin(StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","union.125"),unionTitleInfo.unionName),quitUnion,null,0,true);
                     });
                     PopUpCenter.addPopUp(InputPasswordWin.NAME,inputwin,true,true);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":ResourceManager.getInstance().getString("Globalization","union.126")});
                  }
               }
               else
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(Globalization.tuichuxuanze,this.unionTitleInfo.unionName),this.quitUnion,null,0,true);
               }
            }
         }
         else if(this.memberList.indexOf(event.target) >= 0)
         {
            if(event.target.userID == MainData.getInstance().userData.uid)
            {
               return;
            }
            this.selectedItem = event.target as UnionMemberItem;
            Menu.createMenu(80).addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
            position = event.target.localToGlobal(new Point(event.localX,event.localY));
            Menu.show(position.x,position.y,this.getMenuData(event.target.userID,event.target.userName,event.target.job,event.target.isoffLine));
         }
         else if(event.target == this.emblemBtn)
         {
            PopUpCenter.addPopUp(EmblemWindow.NAME,this.emblemWindow,true,true);
         }
         else if(event.target == this.jifenBtn)
         {
            win = new ScoreTipsWin();
            PopUpCenter.addPopUp(Guid.getUID(),win,true,true);
         }
         else if(event.target == this.setPartyBtn)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUILDCLUB_OPENBANQUET);
         }
      }
      
      public function resetPassword(param1:String, param2:String) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.RESETPASSWORD,[param1,param2]);
      }
      
      public function setUnionMemberPage(param1:int) : void
      {
         this.pageNavigator.currentPage = 1;
      }
      
      private function getMenuData(param1:int, param2:int, param3:int, param4:Boolean) : Array
      {
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         if(this.position == 1)
         {
            _loc5_.push({
               "label":Globalization.chengyuancaozuo,
               "child":_loc6_
            });
            _loc6_.push({
               "label":Globalization.kaichuchengyuan,
               "type":UnionMenuType.EXPEL,
               "userID":param1,
               "userName":param2,
               "job":param3
            });
            _loc6_.push({
               "label":Globalization.zhuanranghuizhang,
               "type":UnionMenuType.TRANSFER,
               "userID":param1,
               "userName":param2,
               "job":param3
            });
            if(param3 == 0)
            {
               _loc6_.push({
                  "label":Globalization.shezhifuhuizhang,
                  "type":UnionMenuType.VICE,
                  "userID":param1,
                  "userName":param2,
                  "job":param3
               });
            }
            else
            {
               _loc6_.push({
                  "label":Globalization.quxiaofuhuizhang,
                  "type":UnionMenuType.CANCEL,
                  "userID":param1,
                  "userName":param2,
                  "job":param3
               });
            }
         }
         else if(this.position == 2)
         {
            if(param3 == 0)
            {
               _loc5_.push({
                  "label":Globalization.chengyuancaozuo,
                  "child":_loc6_
               });
               _loc6_.push({
                  "label":Globalization.kaichuchengyuan,
                  "type":UnionMenuType.EXPEL,
                  "userID":param1,
                  "userName":param2,
                  "job":param3
               });
            }
         }
         _loc5_.push({
            "label":Globalization.chakan,
            "type":UnionMenuType.USERINFO,
            "userID":param1,
            "userName":param2,
            "job":param3
         });
         _loc5_.push({
            "label":Globalization.siliao,
            "type":UnionMenuType.PRIVATECHAT,
            "userID":param1,
            "userName":param2,
            "job":param3
         });
         _loc5_.push({
            "label":Globalization.jiaweihaoyou,
            "type":UnionMenuType.DELETE_FRIEND,
            "userID":param1,
            "userName":param2,
            "job":param3
         });
         _loc5_.push({
            "label":Globalization.jiaruheimingdan,
            "type":UnionMenuType.DELETE_BLACK,
            "userID":param1,
            "userName":param2,
            "job":param3
         });
         _loc5_.push({
            "label":ResourceManager.getInstance().getString("Globalization","union.127"),
            "type":UnionMenuType.IMPEACH,
            "userID":param1,
            "userName":param2,
            "job":param3,
            "isOffLine":param4
         });
         return _loc5_;
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         var data:Object;
         var impeachOK:Function;
         var activity:GuildDefendActi = null;
         var win:InputPasswordWin = null;
         var event:ListEvent = param1;
         Menu.hide();
         data = event.data;
         switch(data.type)
         {
            case UnionMenuType.TRANSFER:
               if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
               {
                  win = new InputPasswordWin(function(param1:String):void
                  {
                     var password:String = param1;
                     PopUpCenter.confirmWin(StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","union.128"),selectedItem.userName),function():void
                     {
                        AppFacade.instance.sendNotification(NoticeConst.UNION_TRANSFER_LEADER,[selectedItem.userID,password]);
                     });
                  });
                  PopUpCenter.addPopUp(InputPasswordWin.NAME,win,true,true);
               }
               break;
            case UnionMenuType.VICE:
               if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","union.129"),this.selectedItem.userName),function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.UNION_SET_VICE_LEADER,selectedItem.userID);
                  });
               }
               break;
            case UnionMenuType.CANCEL:
               if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","union.130"),this.selectedItem.userName),function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.UNION_CANCEL_VICE_LEADER,selectedItem.userID);
                  });
               }
               break;
            case UnionMenuType.EXPEL:
               activity = ActivityManager.getActivityByID(17) as GuildDefendActi;
               if(activity.isActive())
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("unionTechSkill.4"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","union.131"),this.selectedItem.userName),function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.UNION_KICKMEMBER,selectedItem.userID);
                  });
               }
               break;
            case UnionMenuType.USERINFO:
               AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[this.selectedItem.userID,this.selectedItem.userName]);
               break;
            case UnionMenuType.PRIVATECHAT:
               AppFacade.instance.sendNotification(NoticeConst.CHAT_PRIVATECHAT,[this.selectedItem.userID,this.selectedItem.userName]);
               break;
            case UnionMenuType.DELETE_FRIEND:
               AppFacade.instance.sendNotification(NoticeConst.ADD_FRIEND_BYID,this.selectedItem.userID);
               break;
            case UnionMenuType.DELETE_BLACK:
               AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK,this.selectedItem.userID);
               break;
            case UnionMenuType.IMPEACH:
               if(this.selectedItem.userID == this.president_uid)
               {
                  if(this.selectedItem.isoffLine)
                  {
                     impeachOK = function():*
                     {
                        AppFacade.instance.sendNotification(NoticeConst.UNION_IMPEACH);
                     };
                     PopUpCenter.confirmWin(ResourceManager.getInstance().getString("Globalization","union.124"),impeachOK,null,0,true,null);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":ResourceManager.getInstance().getString("Globalization","union.123"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                  }
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":ResourceManager.getInstance().getString("Globalization","union.122"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
         }
      }
      
      private function addMemberOK() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.UNION_BUYMEMBERNUM,this.buyList[this.gold_member_num]);
      }
      
      private function quitUnion() : void
      {
         if(this.position == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.UNION_QUIT_BYLEADER,this.password);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.UNION_QUIT,this.unionTitleInfo.unionName);
         }
      }
      
      public function setUnionInfo(param1:Object) : void
      {
         this.gold_member_num = param1.gold_member_num;
         if(this.gold_member_num == this.buyList.length)
         {
            this.addMemberBtn.setToolTip(ResourceManager.getInstance().getString("Globalization","union.121"));
            this.addMemberBtn.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.addMemberBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         }
         this.post = param1.va_info.post;
         this.slogan = param1.va_info.slogan;
         this.member = int(param1.currMemberNum);
         this.maxMember = int(param1.maxMemberNum);
         this.contriSumTF.htmlText = param1.week_contribute_data;
         this.emblemWindow.setUnionScore(param1.va_info.arrEmblem as Array);
         this.emblemWindow.setUnionLevelEmblem(param1.guild_level,param1.current_emblem_id,param1.reward_point);
         this.president_uid = param1.president_uid;
         this.unionTitleInfo.setUnionInfo(param1.president_uid,param1.name,param1.presidentUname,param1.worldRank,param1.groupRank,param1.guild_level,param1.va_info.post,param1.currMemberNum + "/" + param1.maxMemberNum,param1.reward_point,UrlManager.getEmblemUrl(int(param1.current_emblem_id)));
      }
      
      public function setUnionMember(param1:Array, param2:int) : void
      {
         var _loc4_:UnionMemberItem = null;
         this.memberCount = param2;
         var _loc3_:int = int(this.memberList.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = this.memberList[_loc5_];
            if(param1[_loc5_] != null)
            {
               _loc4_.visible = true;
               if(MainData.getInstance().userData.uid == int(param1[_loc5_].uid))
               {
                  this.rank = int(param1[_loc5_].rank);
               }
               _loc4_.setValues(param1[_loc5_].uname,param1[_loc5_].level,param1[_loc5_].contribute_data,param1[_loc5_].rank,this.getOfficial(param1[_loc5_].official,param1[_loc5_].role_type),param1[_loc5_].status,param1[_loc5_].last_login_time,param1[_loc5_].uid,param1[_loc5_].role_type,String(param1[_loc5_].position),this.getOfficialColor(param1[_loc5_].official,param1[_loc5_].role_type));
            }
            else
            {
               _loc4_.visible = false;
            }
            _loc5_ += 1;
         }
         if(this.rank > 8)
         {
            param2 += 1;
         }
         this.currentPageData = param1;
         var _loc6_:uint = Math.ceil(param2 / this.maxPagePlayer);
         if(_loc6_ == 0)
         {
            _loc6_ = 1;
         }
         if(this.pageNavigator.currentPage > _loc6_)
         {
            this.pageNavigator.currentPage = _loc6_;
         }
         this.pageNavigator.totalPage = _loc6_;
      }
      
      public function updateMemberMax() : void
      {
         this.gold_member_num += 1;
         this.maxMember += this.addMenber;
         if(this.gold_member_num == this.buyList.length)
         {
            this.addMemberBtn.setToolTip(ResourceManager.getInstance().getString("Globalization","union.121"));
            this.addMemberBtn.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.addMemberBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.goumairenshu,this.maxMember.toString())});
         this.unionTitleInfo.setMemberNum(this.member + "/" + this.maxMember);
      }
      
      public function updateMember() : void
      {
         this.getPageMember();
      }
      
      private function getOfficial(param1:int, param2:int) : String
      {
         if(param2 == 0)
         {
            return this.officialList[param1 - 1];
         }
         return this.unionOff[param2];
      }
      
      private function getOfficialColor(param1:int, param2:int) : String
      {
         if(param2 == 0)
         {
            return this.officialColorList[param1 - 1];
         }
         return this.officialColorList[0];
      }
      
      public function changeUnionName(param1:String) : void
      {
         this.unionTitleInfo.unionNameTF.text = param1;
         this.unionTitleInfo.unionName = param1;
      }
      
      public function setPosition(param1:int) : void
      {
         this.btnY = 180;
         this.position = param1;
         switch(this.position)
         {
            case 0:
               this.placardBtn.visible = false;
               this.declarationBtn.visible = false;
               this.emblemBtn.visible = false;
               this.addMemberBtn.visible = false;
               this.resetpasswordBtn.visible = false;
               this.donateBtn.visible = true;
               this.donateBtn.y = this.btnY;
               this.setPartyBtn.visible = false;
               this.quitBtn.text = Globalization.tuichugonghui;
               this.unionNameChangeBtn.visible = false;
               break;
            case 1:
               this.quitBtn.text = ResourceManager.getInstance().getString("Globalization","union.120");
               this.placardBtn.visible = true;
               this.placardBtn.y = this.btnY;
               this.declarationBtn.visible = true;
               this.declarationBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.emblemBtn.visible = true;
               this.emblemBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.addMemberBtn.visible = true;
               this.addMemberBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.donateBtn.visible = true;
               this.donateBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.resetpasswordBtn.visible = true;
               this.resetpasswordBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.setPartyBtn.visible = true;
               this.setPartyBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.unionNameChangeBtn.visible = true;
               break;
            case 2:
               this.quitBtn.text = Globalization.tuichugonghui;
               this.placardBtn.visible = true;
               this.placardBtn.y = this.btnY;
               this.declarationBtn.visible = true;
               this.declarationBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.donateBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.emblemBtn.visible = false;
               this.addMemberBtn.visible = false;
               this.donateBtn.visible = true;
               this.resetpasswordBtn.visible = false;
               this.setPartyBtn.visible = true;
               this.setPartyBtn.y = this.btnY = this.btnY + this.btnheiht;
               this.unionNameChangeBtn.visible = false;
         }
      }
      
      public function setGoldDonate(param1:Number) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         _loc2_ -= 14400 * 1000;
         param1 -= 14400;
         param1 *= 1000;
         var _loc3_:Date = new Date(_loc2_);
         var _loc4_:Date = TimeManager.setTimezoneOffset(param1);
         if(_loc3_.month == _loc4_.month && _loc3_.date == _loc4_.date)
         {
            this.canDonate = false;
         }
         else
         {
            this.canDonate = true;
         }
      }
   }
}

