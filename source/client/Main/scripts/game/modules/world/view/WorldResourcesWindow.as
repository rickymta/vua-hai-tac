package game.modules.world.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.guild.GuildData;
   import game.manager.UIManager;
   import game.modules.world.mediator.WorldResourcesWindowMediator;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.TitleInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class WorldResourcesWindow extends PopUpWindow
   {
      
      private var _attackBtn:Button;
      
      private var _stopBtn:Button;
      
      private var _listBtn:Button;
      
      private var _label1:Label;
      
      private var _label2:Label;
      
      private var _labelshili:TitleInfo;
      
      private var _labelshouyi:TitleInfo;
      
      private var _labeldesc:Label;
      
      private var _resXml:XML;
      
      private var _data:Object;
      
      private var _baseDate:Date = new Date(2012,4,1,20);
      
      private var _timeGap:Number = 172800000;
      
      private var _stopTime:Number;
      
      private var _attackTime:Number;
      
      public function WorldResourcesWindow()
      {
         super(243,246);
         this.initDate();
         this.init();
         AppFacade.instance.registerMediator(new WorldResourcesWindowMediator(null,this));
      }
      
      private function initDate() : void
      {
         if(!Environment.loadingParams.openDateTime)
         {
            return;
         }
         var _loc1_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc2_:int = int(_loc1_[0]);
         var _loc3_:int = int(_loc1_[1]);
         var _loc4_:int = int(_loc1_[2]);
         this._baseDate = new Date(_loc2_,_loc3_,_loc4_,20);
         TimeManager.setDateTimezoneOffset(this._baseDate);
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         addChild(_loc1_);
         _loc1_.setSize(225,90);
         _loc1_.x = 8;
         _loc1_.y = 138;
         this._labelshili = new TitleInfo(null,TextFormatLib.format_0xFFED89_12px);
         addChild(this._labelshili);
         this._labelshili.titleW = 67;
         this._labelshili.x = 5;
         this._labelshili.y = 35;
         this._labelshili.titleText = Globalization.suoshuzhenyin;
         this._labelshouyi = new TitleInfo(null,TextFormatLib.format_0xFFED89_12px);
         addChild(this._labelshouyi);
         this._labelshouyi.titleText = Globalization.jichushouyi;
         this._labelshouyi.x = this._labelshili.x;
         this._labelshouyi.y = this._labelshili.y + this._labelshili.height + 5;
         this._attackBtn = new Button(Globalization.gongda,null,64,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this._attackBtn);
         this._attackBtn.setTextOffset(0,-2);
         this._attackBtn.y = this._labelshouyi.y + this._labelshouyi.height + 10;
         this._attackBtn.x = 9;
         this._listBtn = new Button(Globalization.baomingqingkuang,null,64,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this._listBtn);
         this._listBtn.setTextOffset(0,-2);
         this._listBtn.y = this._attackBtn.y;
         this._listBtn.x = 86;
         this._stopBtn = new Button(Globalization.fangqi,null,64,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this._stopBtn);
         this._stopBtn.setTextOffset(0,-2);
         this._stopBtn.y = this._attackBtn.y;
         this._stopBtn.x = 165;
         this._labeldesc = new Label("",TextFormatLib.format_0xfff5ce_12px);
         addChild(this._labeldesc);
         this._labeldesc.x = _loc1_.x + 10;
         this._labeldesc.y = _loc1_.y + 10;
         this._labeldesc.multiline = true;
         this._labeldesc.wordWrap = true;
         this._labeldesc.width = _loc1_.width - 20;
         this._stopBtn.addEventListener(MouseEvent.CLICK,this.stopBtnEvent);
         this._labelshili.txtContent.addEventListener(MouseEvent.CLICK,this.clickshili);
         this._attackBtn.addEventListener(MouseEvent.CLICK,this.attackBtnEvent);
         this._listBtn.addEventListener(MouseEvent.CLICK,this.clickListBtn);
         this._attackTime = 23 * 60 * 60 * 1000 + 59 * 60 * 1000 + 59 * 60 * 1000;
         this._stopTime = 23 * 60 * 60 * 1000 + 59 * 60 * 1000;
      }
      
      public function isTimeRange(param1:Number) : Boolean
      {
         var _loc2_:Number = TimeManager.getInstance().getTime() - this._baseDate.time;
         _loc2_ %= this._timeGap;
         return _loc2_ <= param1;
      }
      
      private function clickListBtn(param1:Event) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_worldResSignupList,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         _loc2_.data = this._data.id;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function attackBtnEvent(param1:Event) : void
      {
         var _loc2_:XML = WordMapUtil.getWordResItem(this._data.id);
         var _loc3_:GuildData = MainData.getInstance().guildData;
         var _loc4_:String = null;
         if(_loc3_.guild_level < int(_loc2_.@GuildLevel))
         {
            _loc4_ = Globalization.getString("Globalization.276");
         }
         if(_loc4_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc4_});
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_RESSIGNUP,this._data.id);
         close();
      }
      
      private function clickshili(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         this._stopBtn.enabled = true;
         trace(this._data,"弹出公会面板");
      }
      
      override public function show(param1:Object) : void
      {
         this._data = param1;
         var _loc2_:int = int(param1.id);
         this._resXml = WordMapUtil.getWordResItem(_loc2_);
         title = this._resXml.@resName + " Lv." + this._resXml.@level;
         this._labelshouyi.contentText = this._resXml.@income + Globalization.beili;
         if(!param1.guild_id)
         {
            this._labelshili.contentText = WordMapUtil.getWordResItem(param1.id).@campName;
            this._labelshili.contentTextColor = 14423100;
            this._labelshili.txtContent.mouseEnabled = false;
         }
         else if(param1.id == MainData.getInstance().userData.guild_id)
         {
            this._labelshili.contentText = param1.guild_name;
            this._labelshili.contentTextColor = ColorLib.yellow;
            this._labelshili.txtContent.mouseEnabled = true;
         }
         else
         {
            this._labelshili.contentText = param1.guild_name;
            this._labelshili.contentTextColor = ColorLib.yellow;
            this._labelshili.txtContent.mouseEnabled = true;
         }
         if(Boolean(MainData.getInstance().userData.guild_id) && (MainData.getInstance().guildData.role_type == 1 || MainData.getInstance().guildData.role_type == 2))
         {
            this._attackBtn.enabled = true;
         }
         else
         {
            this._attackBtn.enabled = false;
         }
         if(Boolean(MainData.getInstance().userData.guild_id) && (Boolean(MainData.getInstance().guildData.role_type == 1 || MainData.getInstance().guildData.role_type == 2)) && param1.guild_id == MainData.getInstance().userData.guild_id)
         {
            this._stopBtn.enabled = true;
         }
         else
         {
            this._stopBtn.enabled = false;
         }
         if(this.isTimeRange(this._stopTime))
         {
            this._labeldesc.text = Globalization.getString("Globalization.279");
         }
         else
         {
            this._labeldesc.text = Globalization.getString("Globalization.280");
         }
      }
      
      private function checkDesc() : void
      {
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(WorldResourcesWindowMediator.NAME);
         super.dispose();
      }
      
      private function stopBtnEvent(param1:MouseEvent) : void
      {
         var resName:String;
         var event:MouseEvent = param1;
         if(!this.isTimeRange(this._stopTime))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.281")});
            return;
         }
         resName = "[" + this._resXml.@resName + "]";
         PopUpCenter.confirmWin(Globalization.fangqi + resName + Globalization.houbianbuzaixiangyou + resName + Globalization.meiritigongdejichushouyiquedingfangqima,function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PORT_RESGIVEUP,_data.id);
            close();
         },null,0,true);
      }
   }
}

