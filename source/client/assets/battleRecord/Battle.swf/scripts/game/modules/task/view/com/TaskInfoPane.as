package game.modules.task.view.com
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.data.task.enum.TaskTargetType;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskTools;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroSingleHeadImg;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.TitleManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.MoneyInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.utils.AutoLoadBmp;
   import util.Globalization;
   
   public class TaskInfoPane extends UISprite
   {
      
      public var curTaskId:int = -1;
      
      private var lblName:Label;
      
      private var lblfullDesc:TaskRichText;
      
      private var lblaccept:TaskRichText;
      
      private var lblexecute:TaskRichText;
      
      private var tips:TaskTipsPanel;
      
      private var lblfinish:TaskRichText;
      
      private var lblReward:Label;
      
      private var taskImg:AutoLoadBmp;
      
      private var compImg:Bitmap;
      
      private var lblweiwang:Label;
      
      private var lblchenhao:Label;
      
      private var lbljinyan:Label;
      
      private var lblshiwu:Label;
      
      private var lbljianliwupin:Label;
      
      private var lbljianglihuoban:Label;
      
      private var wupinArr:Array;
      
      private var bg:AutoLoadBmp;
      
      private var textbg1:UISkin;
      
      private var textbg2:UISkin;
      
      private var reBeiliinfo:MoneyInfo;
      
      private var reYueliinfo:MoneyInfo;
      
      private var reJingyaninfo:MoneyInfo;
      
      private var friendInfo:HeroSingleHeadImg;
      
      private var lblTitle:Label;
      
      private var mc_complete:MovieClip;
      
      private var key:uint;
      
      public function TaskInfoPane()
      {
         super();
         this.mouseEnabled = false;
         var _loc1_:int = 310;
         this.textbg1 = UIManager.getUISkin("text_bg");
         this.textbg1.setSize(347,50);
         addChild(this.textbg1);
         this.textbg1.y = 30;
         this.textbg2 = UIManager.getUISkin("text_bg");
         this.textbg2.setSize(347,100);
         this.textbg2.y = 85;
         addChild(this.textbg2);
         this.reBeiliinfo = new MoneyInfo(Globalization.beili,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"0",TextFormatLib.format_Verdana_0xFFFFFF_11px,[],144);
         addChild(this.reBeiliinfo);
         this.reYueliinfo = new MoneyInfo(Globalization.yueli,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"0",TextFormatLib.format_Verdana_0xFFFFFF_11px,[],144);
         addChild(this.reYueliinfo);
         this.reJingyaninfo = new MoneyInfo(Globalization.jingyan,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"0",TextFormatLib.format_Verdana_0xFFFFFF_11px,[],144);
         addChild(this.reJingyaninfo);
         this.lblReward = new Label("[" + Globalization.wangchenjiangli + "]",TextFormatLib.format_0xFFB932_12px);
         this.lblName = new Label("",TextFormatLib.format_0xFFB932_14px);
         this.lblfullDesc = new TaskRichText(_loc1_,true);
         this.lblaccept = new TaskRichText(224);
         this.lblexecute = new TaskRichText(224);
         this.lblfinish = new TaskRichText(224);
         this.lblweiwang = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_11px);
         this.lblchenhao = new Label("[" + Globalization.getString("Gl.52") + "]",TextFormatLib.format_0xFFB932_12px);
         this.lblTitle = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblTitle.textColor = 16737792;
         this.lbljinyan = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_11px);
         this.lblshiwu = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_11px);
         this.lbljianliwupin = new Label("[" + Globalization.getString("Globalization.360") + "]",TextFormatLib.format_0xFFB932_12px);
         this.lbljianglihuoban = new Label("[" + Globalization.getString("Globalization.359") + "]",TextFormatLib.format_0xFFB932_12px);
         this.tips = new TaskTipsPanel();
         addChild(this.lblweiwang);
         addChild(this.lblchenhao);
         addChild(this.lbljinyan);
         addChild(this.lblReward);
         addChild(this.lblName);
         addChild(this.lblfullDesc);
         addChild(this.lblaccept);
         addChild(this.lblexecute);
         addChild(this.lblfinish);
         addChild(this.tips);
         addChild(this.lblshiwu);
         addChild(this.lbljianliwupin);
         addChild(this.lbljianglihuoban);
         addChild(this.lblTitle);
         this.taskImg = new AutoLoadBmp();
         addChild(this.taskImg);
         this.taskImg.x = this.textbg1.width - 100;
         this.taskImg.y = this.textbg2.y + 5;
         var _loc2_:int = this.lblReward.y = this.textbg2.y + this.textbg2.height + 5;
         this.lblReward.x = 20;
         _loc2_ += this.lblReward.height;
         this.reYueliinfo.y = this.reBeiliinfo.y = _loc2_;
         this.reBeiliinfo.x = 24;
         this.reYueliinfo.x = this.reBeiliinfo.x + this.reBeiliinfo.width + 10;
         this.reJingyaninfo.x = this.reBeiliinfo.x;
         this.reJingyaninfo.y = this.reBeiliinfo.y + 23;
         this.lblName.x = 20;
         this.lblName.y = 10;
         this.lblaccept.y = this.textbg2.y + 5;
         this.lblexecute.y = this.textbg2.y + 5;
         this.lbljianliwupin.x = 4;
         this.lblfinish.x = this.lblexecute.x = this.lblaccept.x = 20;
         this.lblTitle.y = this.lblchenhao.y = this.lbljianglihuoban.y = this.lbljianliwupin.y = this.reBeiliinfo.y + 58;
         this.lblchenhao.x = this.lbljianglihuoban.x = this.lbljianliwupin.x + 220;
         this.lblTitle.x = this.lblchenhao.x + 50;
         this.wupinArr = [];
         this.addEventListener(TextEvent.LINK,this.textLink);
         this.friendInfo = new HeroSingleHeadImg();
         addChild(this.friendInfo);
         this.mc_complete = AssetManager.getMc("MC_finish");
         this.addChild(this.mc_complete);
         this.mc_complete.x = 230;
         this.mc_complete.y = -25;
         this.mc_complete.mouseEnabled = false;
         this.mc_complete.mouseChildren = false;
      }
      
      private function textLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TASK_LINKCLICK,[param1.text,this.curTaskId]);
      }
      
      private function clear() : void
      {
         var _loc1_:UISprite = null;
         for each(_loc1_ in this.wupinArr)
         {
            this.removeChild(_loc1_);
            _loc1_.dispose();
         }
         this.wupinArr.length = 0;
      }
      
      public function initdata(param1:int) : void
      {
         var _loc10_:int = 0;
         var _loc11_:Slot = null;
         this.curTaskId = param1;
         var _loc2_:int = 0;
         this.clear();
         var _loc3_:XML = XmlManager.taskConf[param1] as XML;
         var _loc4_:TaskInfo = MainData.getInstance().taskData.getTaskInfo(param1);
         this.lblName.text = _loc3_.@taskName;
         this.lblfullDesc.text = _loc3_.@fullDesc;
         this.lblfullDesc.x = 22;
         this.lblfullDesc.y = this.textbg1.y + 5;
         this.addTips();
         if(_loc3_.@bmpId != "")
         {
            this.taskImg.setUrl("bitmaps/task/desc/" + _loc3_.@bmpId + ".png");
            this.taskImg.visible = true;
         }
         else
         {
            this.taskImg.visible = false;
         }
         this.reBeiliinfo.setTxt(TaskTools.getRewardBeiLi(param1).toString());
         this.reYueliinfo.setTxt(TaskTools.getRewardYueLi(param1).toString());
         var _loc5_:int = TaskTools.getRewardJingYan(param1);
         this.reJingyaninfo.setTxt(_loc5_.toString());
         this.reJingyaninfo.visible = Boolean(_loc5_);
         var _loc6_:Array = TaskTools.getRewardWupinList(param1);
         var _loc7_:int = this.lbljianliwupin.x + 60;
         if(_loc6_.length)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc6_.length)
            {
               _loc11_ = _loc6_[_loc10_];
               _loc11_.y = this.lblReward.y + 65;
               _loc11_.x = _loc7_ + _loc10_ * 52;
               addChild(_loc11_);
               this.wupinArr.push(_loc11_);
               _loc10_++;
            }
         }
         var _loc8_:int = TaskTools.getRewardHuoban(param1);
         this.friendInfo.y = this.lblReward.y + 65;
         this.friendInfo.x = this.lbljianglihuoban.x + 70;
         if(_loc8_)
         {
            this.friendInfo.tid = _loc8_;
            this.friendInfo.visible = true;
            this.lbljianglihuoban.visible = true;
         }
         else
         {
            this.lbljianglihuoban.visible = false;
            this.friendInfo.visible = false;
         }
         var _loc9_:int = TaskTools.getRewardChengHao(param1);
         if(_loc9_)
         {
            this.lblchenhao.visible = true;
            this.lblTitle.visible = true;
            this.lblTitle.text = "[" + TitleManager.getInstance().getTitleNameByID(_loc9_).titleName + "]";
         }
         else
         {
            this.lblchenhao.visible = false;
            this.lblTitle.visible = false;
         }
      }
      
      public function addTips() : void
      {
         this.mc_complete.stop();
         if(this.mc_complete.parent)
         {
            this.mc_complete.parent.removeChild(this.mc_complete);
         }
         Core.frameAdv.clearForId(this.key);
         this.lblaccept.visible = false;
         this.lblexecute.visible = false;
         this.lblfinish.visible = false;
         this.tips.visible = false;
         var _loc1_:TaskInfo = MainData.getInstance().taskData.getTaskInfo(this.curTaskId);
         var _loc2_:XML = XmlManager.taskConf[this.curTaskId] as XML;
         switch(_loc1_.taskState)
         {
            case TaskState.t_canAccept:
               this.lblaccept.text = _loc2_.@track_accept;
               this.lblaccept.visible = true;
               break;
            case TaskState.t_Execute:
            case TaskState.t_Finish:
               this.lblexecute.text = _loc2_.@track_execute;
               this.lblfinish.text = _loc2_.@track_finish;
               this.lblexecute.visible = true;
               this.lblfinish.visible = true;
               if(_loc2_.@taskType != TaskTargetType.m_findHuman)
               {
                  this.tips.initData(_loc2_.@tips,_loc1_,224);
                  this.tips.visible = true;
                  this.tips.y = this.lblexecute.height + this.lblexecute.y;
                  this.lblfinish.y = this.tips.height + this.tips.y;
                  this.tips.x = 20;
               }
               else
               {
                  this.lblfinish.y = this.lblexecute.height + this.lblexecute.y;
               }
               break;
            case TaskState.t_Complete:
               this.key = Core.frameAdv.delayedCall(this.mc_complete.totalFrames - 1,this.playEnd);
               this.mc_complete.gotoAndPlay(1);
               this.addChild(this.mc_complete);
         }
      }
      
      private function playEnd() : void
      {
         this.mc_complete.stop();
      }
      
      public function refresh(param1:int) : void
      {
         if(param1 != this.curTaskId)
         {
            return;
         }
         this.addTips();
      }
   }
}

