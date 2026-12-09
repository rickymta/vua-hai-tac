package game.modules.task.view
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import game.data.task.enum.TaskState;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.guide.view.GuideArrow;
   import game.modules.task.enum.BtnCmdType;
   import game.modules.task.enum.NpcConst;
   import game.modules.task.events.CmdBtnEvent;
   import game.modules.task.guide.GuideTools;
   import game.modules.task.model.CmdData;
   import game.modules.task.model.NPCData;
   import game.modules.task.model.TalkData;
   import game.modules.task.model.TaskTools;
   import game.modules.task.view.com.RewardPane;
   import game.modules.task.view.com.TaskCmdBtn;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.ScaleWindow;
   import mmo.utils.AutoLoadBmpForSwf;
   
   public class NPCDialogWindow extends ScaleWindow
   {
      
      private var lblName:Label;
      
      private var lblTalk:TextField;
      
      private var headImg:AutoLoadBmpForSwf;
      
      private var btncmdArr:Array = [];
      
      private var rewardPane:RewardPane;
      
      private var closeBtn:ImgButton;
      
      private var headox:int = 900;
      
      private var dialog_split:Bitmap;
      
      private var cmdPane:ScrollPane;
      
      public function NPCDialogWindow()
      {
         super(UIManager.getUISkin("win_npc"));
         this.isLive = true;
         this.allowDrag = false;
         this.init();
      }
      
      private function init() : void
      {
         this.lblName = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         addToPane(this.lblName);
         this.lblTalk = new TextField();
         this.lblTalk.mouseEnabled = false;
         this.lblTalk.mouseWheelEnabled = false;
         this.lblTalk.defaultTextFormat = TextFormatLib.format_0xFFF5CE_12px_leading4;
         this.lblTalk.filters = [FilterLib.glow_0x272727];
         this.lblTalk.multiline = true;
         this.lblTalk.wordWrap = true;
         this.lblTalk.width = 356;
         this.lblTalk.autoSize = "left";
         addToPane(this.lblTalk);
         this.headImg = new AutoLoadBmpForSwf();
         addChildAt(this.headImg,0);
         this.lblName.x = 31;
         this.lblName.y = 10;
         this.lblTalk.x = 40;
         this.lblTalk.y = 42;
         this.headImg.x = 380;
         this.headImg.y = -30;
         this.rewardPane = new RewardPane();
         this.rewardPane.mouseEnabled = false;
         this.rewardPane.x = 15;
         this.rewardPane.y = this.lblTalk.y;
         addToPane(this.rewardPane);
         AppFacade.instance.registerMediator(new NPCDialogWindowMediator(null,this));
         this.closeBtn = new ImgButton(UIManager.getMultiUISkin("btn_close"));
         addChild(this.closeBtn);
         this.closeBtn.x = this.width - this.closeBtn.width - 66;
         this.closeBtn.y = 8;
         this.closeBtn.addEventListener(MouseEvent.CLICK,function():void
         {
            close();
         });
         this.cmdPane = new ScrollPane(400,92);
         addToPane(this.cmdPane);
         this.cmdPane.nowUpdateUI();
      }
      
      private function clear() : void
      {
         var _loc1_:TaskCmdBtn = null;
         while(this.btncmdArr.length > 0)
         {
            _loc1_ = TaskCmdBtn(this.btncmdArr.pop());
            _loc1_.parent.removeChild(_loc1_);
            _loc1_.dispose();
         }
      }
      
      private function addAdvMenuBtn(param1:Array, param2:int) : void
      {
         var _loc4_:CmdData = null;
         var _loc5_:TaskCmdBtn = null;
         this.cmdPane.y = param2;
         param2 = 0;
         var _loc3_:int = 22;
         for each(_loc4_ in param1)
         {
            _loc5_ = new TaskCmdBtn(_loc4_.text ? _loc4_.text : "",_loc4_.imgid,_loc4_.color);
            _loc5_.cmdData = _loc4_;
            if(_loc4_.htmlText)
            {
               _loc5_.htmlText = _loc4_.htmlText;
            }
            this.cmdPane.addToPane(_loc5_);
            _loc5_.setBgWidht(344);
            _loc5_.y += param2;
            param2 += _loc3_;
            _loc5_.x = 45;
            this.btncmdArr.push(_loc5_);
            _loc5_.addEventListener(MouseEvent.CLICK,this.menuBtnClick);
         }
      }
      
      private function menuBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:TaskCmdBtn = param1.currentTarget as TaskCmdBtn;
         this.dispatchEvent(new CmdBtnEvent(CmdBtnEvent.clickCmdEvent,_loc2_.cmdData));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(NPCDialogWindowMediator.NAME);
      }
      
      override public function reLocation() : void
      {
         this.x = Core.stgW / 2 - (Core.baseStgW / 2 - 248) >> 0;
         this.y = Core.stgH - 520;
      }
      
      override public function show(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_StoryWin,ModuleParams.act_Close));
         this.clear();
         var _loc2_:TalkData = param1 as TalkData;
         var _loc3_:XML = XmlManager.npcConf[_loc2_.npcid] as XML;
         this.lblName.text = _loc3_.@npcName;
         this.lblTalk.htmlText = TaskTools.transStr(_loc2_.msg);
         this.loadHeader(int(_loc3_.@headid));
         var _loc4_:int = this.lblTalk.y + this.lblTalk.height;
         if(this.checkShowReward(_loc2_.cmds))
         {
            this.rewardPane.visible = true;
            this.rewardPane.initData(NPCData.lastClickTaskId);
         }
         else
         {
            this.rewardPane.visible = false;
            this.rewardPane.clear();
         }
         _loc4_ = 143;
         this.addAdvMenuBtn(_loc2_.cmds,_loc4_);
         this.checkGuide(_loc2_);
      }
      
      private function checkShowReward(param1:Array) : Boolean
      {
         var _loc3_:CmdData = null;
         var _loc2_:Boolean = false;
         for each(_loc3_ in param1)
         {
            if(_loc3_.cmdType == BtnCmdType.m_nFinish || _loc3_.cmdType == BtnCmdType.m_nAccept || _loc3_.cmdType == BtnCmdType.m_nTaskNext)
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      private function loadHeader(param1:int) : void
      {
         var id:int = param1;
         if(id == NpcConst.guildNpcId)
         {
            id = NpcConst.guildNpcHeaderId;
         }
         this.headImg.x = XmlManager.npcheaderXml.elements().(@id == id)[0].@x - 248 >> 0;
         this.headImg.setUrl(UrlManager.getNPCHeaderUrl(id),"NPCHEADER_" + id,function():void
         {
            headImg.y = 520 - headImg.height;
         },false);
      }
      
      override public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         super.close();
      }
      
      private function checkGuide(param1:TalkData) : void
      {
         var _loc3_:TaskCmdBtn = null;
         var _loc4_:String = null;
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         var _loc2_:Object = GuideTools.ins.getTalkGuide(param1.talkid);
         if(_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this,_loc2_.tips,[28,_loc2_.y]]);
         }
         else if(param1.dialogid == 1)
         {
            for each(_loc3_ in this.btncmdArr)
            {
               if(_loc3_.cmdData.cmdType == BtnCmdType.m_nTaskCmd && GuideTools.ins.isGuideTask(_loc3_.cmdData.data.taskid))
               {
                  _loc4_ = _loc3_.cmdData.data.taskstate == TaskState.t_Finish ? GuideTools.tips3 : GuideTools.tips2;
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this,_loc4_,[28,157]]);
                  break;
               }
            }
         }
      }
   }
}

