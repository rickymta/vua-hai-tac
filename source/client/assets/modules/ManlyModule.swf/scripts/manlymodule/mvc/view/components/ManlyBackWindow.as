package manlymodule.mvc.view.components
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ManlyBackWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ManlyBackWindow";
      
      private var scrollPane:ScrollPane;
      
      private var contentSp:Sprite;
      
      public var buildArr:Array = [];
      
      private var buildBtn:Button;
      
      private var cancelBtn:Button;
      
      private var tipsLb:Label;
      
      public var backData:HeroDetailData;
      
      private var curGrade:int;
      
      private var lowGrade:int;
      
      private var maxGrade:int;
      
      private var manlyNum:int;
      
      public var attckLb:Label;
      
      public var defenLb:Label;
      
      public var hpLb:Label;
      
      public var goldLb:Label;
      
      private var backInfoArr:Array = [];
      
      private var costGold:int;
      
      private var curBackNum:int;
      
      private var curItemId:int;
      
      private var curNeedCostItemNum:int;
      
      private var backPercent:int;
      
      private var goldPercent:int;
      
      private var needOneNum:int;
      
      private var haveItemNum:int;
      
      private var curItemName:String;
      
      private var curGold:int;
      
      private var attGold:int;
      
      private var defGold:int;
      
      private var hpGold:int;
      
      private var tbg:UISkin;
      
      private var itemCostIcon:UISkin;
      
      private var goldIcon:UISkin;
      
      public function ManlyBackWindow()
      {
         super(360,450);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("ManlyBackTitle").bitmapData,-15);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 11;
         _loc1_.y = 30;
         _loc1_.setSize(335,365);
         addChild(_loc1_);
         this.scrollPane = new ScrollPane(330,280);
         this.scrollPane.x = 5;
         this.scrollPane.y = 50;
         addChild(this.scrollPane);
         this.contentSp = new Sprite();
         this.contentSp.x = 20;
         this.contentSp.y = 10;
         this.scrollPane.addToPane(this.contentSp);
         this.tbg = UIManager.getUISkin("train_bg");
         this.tbg.width = 300;
         this.tbg.height = 100;
         this.tbg.x = 28;
         this.tbg.y = _loc1_.y + 250;
         var _loc2_:int = 30;
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc3_.width = 280;
         _loc3_.height = 23;
         _loc3_.x = 37;
         _loc3_.y = _loc1_.y + 260 + _loc2_;
         addChild(_loc3_);
         this.itemCostIcon = UIManager.getUISkin("manlyDefIcon");
         this.itemCostIcon.x = 42;
         this.itemCostIcon.y = _loc1_.y + 262 + _loc2_;
         addChild(this.itemCostIcon);
         this.attckLb = new Label(Globalization.getString("manlyBackWin.1"),TextFormatLib.format_0xffeb0d_12px);
         this.attckLb.x = 40 + 17;
         this.attckLb.y = _loc1_.y + 262 + _loc2_;
         addChild(this.attckLb);
         this.itemCostIcon = UIManager.getUISkin("manlyHpIcon");
         this.itemCostIcon.x = this.attckLb.x + 145 - 15;
         this.itemCostIcon.y = _loc1_.y + 262 + _loc2_;
         addChild(this.itemCostIcon);
         this.defenLb = new Label(Globalization.getString("manlyBackWin.2"),TextFormatLib.format_0x2ede4f_12px);
         this.defenLb.x = this.attckLb.x + 145;
         this.defenLb.y = this.attckLb.y;
         addChild(this.defenLb);
         _loc3_ = UIManager.getUISkin("text_bg_2");
         _loc3_.width = 280;
         _loc3_.height = 23;
         _loc3_.x = 37;
         _loc3_.y = this.attckLb.y + 33;
         addChild(_loc3_);
         this.itemCostIcon = UIManager.getUISkin("manlyAttIcon");
         this.itemCostIcon.x = 42;
         this.itemCostIcon.y = this.attckLb.y + 35;
         addChild(this.itemCostIcon);
         this.hpLb = new Label(Globalization.getString("manlyBackWin.3"),TextFormatLib.format_0xfb3507_12px);
         this.hpLb.x = this.attckLb.x;
         this.hpLb.y = this.attckLb.y + 35;
         addChild(this.hpLb);
         this.goldIcon = UIManager.getUISkin("gold");
         this.goldIcon.x = this.hpLb.x + 145 - 15;
         this.goldIcon.y = this.attckLb.y + 38;
         addChild(this.goldIcon);
         this.goldIcon.visible = false;
         this.goldLb = new Label("",TextFormatLib.format_0xffeb0d_12px);
         this.goldLb.x = this.hpLb.x + 145;
         this.goldLb.y = this.hpLb.y;
         addChild(this.goldLb);
         this.goldLb.visible = false;
         this.tipsLb = new Label(Globalization.getString("StrongWorldFight.2"),TextFormatLib.format_0x00FF00_12px,null,false);
         this.tipsLb.x = 17;
         this.tipsLb.width = 310;
         this.tipsLb.y = _loc1_.y + 207 + 115;
         this.tipsLb.autoSize = "center";
         this.buildBtn = new Button(Globalization.getString("petSkillPill.5"),TextFormatLib.format_0xffb932_12px,70);
         this.buildBtn.x = 90;
         this.buildBtn.y = _loc1_.y + 247 + 125;
         addChild(this.buildBtn);
         this.cancelBtn = new Button(Globalization.getString("petSkillPill.6"),TextFormatLib.format_0xffb932_12px,70);
         this.cancelBtn.x = this.buildBtn.x + 100;
         this.cancelBtn.y = this.buildBtn.y;
         addChild(this.cancelBtn);
         this.buildBtn.addEventListener(MouseEvent.CLICK,this.buildHandler);
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.cancelHandler);
      }
      
      public function updateItemNumAndGoldNum(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc13_:* = undefined;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         for(_loc13_ in param1)
         {
            if(int(_loc13_) == 0)
            {
               this.setLbvalue(int(_loc13_),param1);
            }
            else if(int(_loc13_) == 1)
            {
               this.setLbvalue(int(_loc13_),param1);
            }
            else if(int(_loc13_) == 2)
            {
               this.setLbvalue(int(_loc13_),param1);
            }
         }
      }
      
      private function setLbvalue(param1:int, param2:Array = null) : void
      {
         var index:int = param1;
         var curArr:Array = param2;
         var t:int = index;
         var manlyArr:Array = curArr;
         if(manlyArr)
         {
            this.curBackNum = manlyArr[t];
         }
         else
         {
            this.curBackNum = 0;
         }
         this.curItemId = this.backInfoArr[t][0];
         this.backPercent = this.backInfoArr[t][1];
         this.needOneNum = this.backInfoArr[t][2];
         this.goldPercent = this.backInfoArr[t][3];
         this.curNeedCostItemNum = this.curBackNum / this.backPercent * this.needOneNum;
         this.haveItemNum = MainData.getInstance().bagData.getNumItemByItemTemplate(this.curItemId);
         this.curItemName = XmlManager.itemsConf.children().item.(@id == curItemId).attribute("name");
         if(this.curNeedCostItemNum - this.haveItemNum > 0)
         {
            this.curGold = Math.floor((this.curNeedCostItemNum - this.haveItemNum) * this.goldPercent);
         }
         else
         {
            this.curGold = 0;
         }
         if(t == 0)
         {
            this.attckLb.text = this.curItemName + this.curNeedCostItemNum + "/" + this.haveItemNum;
            this.attGold = this.curGold;
         }
         else if(t == 1)
         {
            this.defenLb.text = this.curItemName + this.curNeedCostItemNum + "/" + this.haveItemNum;
            this.defGold = this.curGold;
         }
         else if(t == 2)
         {
            this.hpLb.text = this.curItemName + this.curNeedCostItemNum + "/" + this.haveItemNum;
            this.hpGold = this.curGold;
         }
         this.costGold = int(this.attGold + this.defGold + this.hpGold);
         if(this.costGold == 0)
         {
            this.goldLb.visible = false;
            this.goldIcon.visible = false;
         }
         else
         {
            this.goldIcon.visible = true;
            this.goldLb.visible = true;
            this.goldLb.text = Globalization.getString("manlyBackWin.5") + this.costGold;
         }
      }
      
      private function buildHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var curObj:Object = null;
         var curBuild:ManlyBackLittleComp = null;
         var e:MouseEvent = param1;
         var backB:Boolean = true;
         var sendBuildArr:Array = [];
         curObj = new Object();
         var t:int = 0;
         while(t < this.buildArr.length)
         {
            curBuild = ManlyBackLittleComp(this.buildArr[t]);
            if(t == 0)
            {
               curObj.attack = curBuild.curGrade;
            }
            else if(t == 1)
            {
               curObj.defense = curBuild.curGrade;
            }
            else if(t == 2)
            {
               curObj.hp = curBuild.curGrade;
            }
            if(curBuild.curGrade != curBuild.maxLv)
            {
               backB = false;
            }
            t++;
         }
         if(backB)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("manlyBack.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.costGold > MainData.getInstance().userData.gold_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.25"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.costGold > 0)
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_MANLY_BACK_TIPS))
            {
               AppFacade.instance.sendNotification(NoticeConst.MANLY_BACK_TO_TELL,{
                  "obj":curObj,
                  "gold":this.costGold
               });
            }
            else
            {
               _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
               {
                  var pop:ConfirmSwitchShowWindow = null;
                  var dt:Array = null;
                  var _check:Function = null;
                  var _confirmCallback:Function = null;
                  var popTXT:String = param1;
                  var note:String = param2;
                  var node:int = param3;
                  var onlyName:String = param4;
                  _check = function():void
                  {
                     dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                     AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                  };
                  _confirmCallback = function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.MANLY_BACK_TO_TELL,{
                        "obj":curObj,
                        "gold":costGold
                     });
                  };
                  pop = PopUpCenter.confirmSwitchShowWin(Core.popContainer,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                  (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
               };
               _confirmPOP(StringUtil.substitute(Globalization.getString("manlyBack.1"),this.costGold),"",CloseNoticeFuncNode.NODE_MANLY_BACK_TIPS);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.MANLY_BACK_TO_TELL,{
               "obj":curObj,
               "gold":0
            });
         }
      }
      
      private function cancelHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(ManlyBackWindow.NAME))
         {
            PopUpCenter.removePopUp(ManlyBackWindow.NAME);
         }
      }
      
      public function getLowAndNeedGradeFun() : void
      {
         var curHtid:int = int(this.backData.htid);
         if(MainData.getInstance().manlyData.judeOneManlyHero(curHtid))
         {
            this.lowGrade = 0;
         }
         else if(MainData.getInstance().manlyData.judeAfterOneManlyHero(curHtid))
         {
            this.lowGrade = int(XmlManager.manlyHeroXML.children().(@afterTransferTid == curHtid).attribute("needDomineerlevel"));
         }
         else if(MainData.getInstance().manlyData.judeAfterTwoManlyHero(curHtid))
         {
            this.lowGrade = XmlManager.manlyHeroXML.children().(@afterTransferTid == curHtid).attribute("needDomineerlevel");
         }
         else
         {
            this.lowGrade = 0;
         }
      }
      
      public function addContainer() : void
      {
         var t:int;
         var i:int;
         var setNum:Function;
         var curArr:Array = null;
         var tx:TextFormat = null;
         var littComp:ManlyBackLittleComp = null;
         var buildStr:String = XmlManager.domineer.children()[0].attribute("needitem");
         var curIdArr:Array = buildStr.split(",");
         this.backInfoArr = [];
         t = 0;
         while(t < curIdArr.length)
         {
            curArr = String(curIdArr[t]).split("|");
            this.backInfoArr.push(curArr);
            t++;
         }
         i = 0;
         while(i < curIdArr.length)
         {
            if(i == 0)
            {
               tx = TextFormatLib.format_0xffeb0d_12px;
               this.setLbvalue(i,null);
            }
            else if(i == 1)
            {
               tx = TextFormatLib.format_0x2ede4f_12px;
               this.setLbvalue(i,null);
            }
            else if(i == 2)
            {
               tx = TextFormatLib.format_0xfb3507_12px;
               this.setLbvalue(i,null);
            }
            littComp = new ManlyBackLittleComp(i,tx);
            if(this.backData != null)
            {
               setNum = function(param1:Object):void
               {
                  maxGrade = param1.level;
                  manlyNum = param1.expe;
               };
               if(i == 0)
               {
                  if(Boolean(this.backData.hakiInfo) && this.backData.hakiInfo.length != 0)
                  {
                     setNum(this.backData.hakiInfo.attack);
                  }
               }
               else if(i == 1)
               {
                  if(Boolean(this.backData.hakiInfo) && this.backData.hakiInfo.length != 0)
                  {
                     setNum(this.backData.hakiInfo.defense);
                  }
               }
               else if(i == 2)
               {
                  if(Boolean(this.backData.hakiInfo) && this.backData.hakiInfo.length != 0)
                  {
                     setNum(this.backData.hakiInfo.hp);
                  }
               }
            }
            littComp.setItemInfo(i,this.lowGrade,this.maxGrade,this.manlyNum,this.backInfoArr);
            littComp.y = i * 90;
            this.contentSp.addChild(littComp);
            this.buildArr.push(littComp);
            i++;
         }
      }
      
      override public function dispose() : void
      {
         if(this.scrollPane)
         {
            this.scrollPane.dispose();
         }
         super.dispose();
      }
   }
}

