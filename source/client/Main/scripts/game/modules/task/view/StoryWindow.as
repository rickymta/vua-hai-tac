package game.modules.task.view
{
   import flash.display.Bitmap;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Rectangle;
   import game.data.*;
   import game.manager.AssetManager;
   import game.manager.KeyboardManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.task.TaskMediator;
   import game.modules.task.enum.BtnCmdType;
   import game.modules.task.enum.TalkDirType;
   import game.modules.task.model.CmdData;
   import game.modules.task.model.TaskTools;
   import game.modules.task.view.com.TaskRichText;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   import mmo.utils.AutoLoadBmpForSwf;
   import util.Globalization;
   
   public class StoryWindow extends WindowModel
   {
      
      private var lblName:Label;
      
      private var leftbgBmp:Bitmap;
      
      private var rightbgBmp:Bitmap;
      
      private var msg:TaskRichText;
      
      private var rightHeaderBmp:AutoLoadBmpForSwf;
      
      private var leftHeaderBmp:AutoLoadBmpForSwf;
      
      private var dialogXml:XML;
      
      private var bgSkin:UISkin;
      
      private var lblnext:Label;
      
      public var mouseBmp:Bitmap;
      
      private var mouseFrm:int = 6;
      
      private var mouseKey:int;
      
      private var mousebmpKey:String = "talkmouse1";
      
      public function StoryWindow()
      {
         super();
         this.isLive = true;
         this.allowDrag = false;
         this.bgSkin = new UISkin(AssetManager.getImgData("npcDialogBg"),new Rectangle(230,72,27,1));
         addChild(this.bgSkin);
         this.bgSkin.width = 1000;
         this.lblName = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         addChild(this.lblName);
         this.lblName.y = 5;
         this.lblName.x = 45;
         this.msg = new TaskRichText(910,true,TextFormatLib.format_0xFFF5CE_14px_leading4);
         this.msg.filters = [FilterLib.glow_0x272727];
         addChild(this.msg);
         this.msg.x = 35;
         this.msg.y = 55;
         this.lblnext = new Label(Globalization.getString("Globalization.361"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addChild(this.lblnext);
         this.lblnext.x = 812;
         this.lblnext.y = 160;
         this.mouseBmp = new Bitmap();
         addChild(this.mouseBmp);
         this.mouseBmp.x = 782;
         this.mouseBmp.y = 142;
         var _loc1_:Bitmap = AssetManager.getImg("linkdir");
         _loc1_.y = this.lblnext.y + 2;
         _loc1_.x = this.lblnext.x - _loc1_.width - 2;
         this.rightHeaderBmp = new AutoLoadBmpForSwf();
         addChildAt(this.rightHeaderBmp,0);
         this.leftHeaderBmp = new AutoLoadBmpForSwf();
         addChildAt(this.leftHeaderBmp,0);
         this.leftHeaderBmp.scaleX = -1;
         AppFacade.instance.registerMediator(new StoryWindowMediator(null,this));
      }
      
      public function runMouse() : void
      {
         var start:Function = null;
         start = function():void
         {
            mousebmpKey = mousebmpKey == "talkmouse1" ? "talkmouse2" : "talkmouse1";
            mouseBmp.bitmapData = UIManager.getUISkin(mousebmpKey).bitmapData;
         };
         this.stopMouse();
         this.mouseKey = Core.frameAdv.setInterval(this.mouseFrm,start);
      }
      
      private function stopMouse() : void
      {
         Core.frameAdv.clearForId(this.mouseKey);
         this.mouseKey = 0;
      }
      
      override public function close() : void
      {
         this.stopMouse();
         super.close();
         KeyboardManager.instance.lockState = false;
      }
      
      override public function show(param1:Object) : void
      {
         var lXml:XML = null;
         var leftx:int = 0;
         var rXml:XML = null;
         var data:Object = param1;
         this.runMouse();
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_NPCDialog,ModuleParams.act_Close));
         this.dialogXml = data as XML;
         this.lblName.text = TaskTools.transStr(this.dialogXml.@talkName);
         this.lblName.x = (155 - this.lblName.width) / 2 + 45 >> 0;
         this.msg.text = TaskTools.transStr(this.dialogXml.@msg);
         this.x = 120;
         this.y = Core.stgH - 190;
         if(!int(this.dialogXml.@leftHeaderId))
         {
            this.leftHeaderBmp.visible = false;
         }
         else
         {
            this.leftHeaderBmp.visible = true;
            this.leftHeaderBmp.setUrl("swfs/npcHeads/" + this.getHeadId(this.dialogXml.@leftHeaderId) + ".swf","NPCHEADER_" + this.getHeadId(this.dialogXml.@leftHeaderId),function():void
            {
               leftHeaderBmp.y = 185 + -leftHeaderBmp.height;
            },false);
            lXml = XmlManager.npcheaderXml.elements().(@id == getHeadId(dialogXml.@leftHeaderId))[0] as XML;
            if(lXml)
            {
               leftx = int(lXml.@x);
               this.leftHeaderBmp.x = 1260 - leftx - 120;
            }
         }
         if(!int(this.dialogXml.@rightHeaderId))
         {
            this.rightHeaderBmp.visible = false;
         }
         else
         {
            this.rightHeaderBmp.visible = true;
            this.rightHeaderBmp.setUrl("swfs/npcHeads/" + this.getHeadId(this.dialogXml.@rightHeaderId) + ".swf","NPCHEADER_" + this.getHeadId(this.dialogXml.@rightHeaderId),function():void
            {
               rightHeaderBmp.y = 185 + -rightHeaderBmp.height;
            },false);
            rXml = XmlManager.npcheaderXml.elements().(@id == getHeadId(dialogXml.@rightHeaderId))[0] as XML;
            if(rXml)
            {
               this.rightHeaderBmp.x = rXml.@x - 120;
            }
         }
         if(int(this.dialogXml.@dir) == TalkDirType.left)
         {
            this.rightHeaderBmp.filters = [new ColorMatrixFilter([0.4,0,0,0,0,0,0.4,0,0,0,0,0,0.4,0,0,0,0,0,1,0])];
            this.leftHeaderBmp.filters = [];
            this.addChildAt(this.rightHeaderBmp,0);
            this.addChildAt(this.leftHeaderBmp,1);
         }
         else
         {
            this.leftHeaderBmp.filters = [new ColorMatrixFilter([0.4,0,0,0,0,0,0.4,0,0,0,0,0,0.4,0,0,0,0,0,1,0])];
            this.rightHeaderBmp.filters = [];
            this.addChildAt(this.leftHeaderBmp,0);
            this.addChildAt(this.rightHeaderBmp,1);
         }
         Core.stg.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         KeyboardManager.instance.lockState = true;
      }
      
      private function getHeadId(param1:String) : String
      {
         var data:XML = null;
         var value:String = param1;
         if(value == "999")
         {
            data = XmlManager.roleConf.elements().(@id == MainData.getInstance().userData.utid)[0] as XML;
            if(Boolean(data) && Boolean(data.@halfbody2))
            {
               return data.@halfbody2;
            }
         }
         return value;
      }
      
      override public function reLocation() : void
      {
         this.x = Core.stgW / 2 - (Core.baseStgW / 2 - 120) >> 0;
         this.y = Core.stgH - 185 >> 0;
      }
      
      private function mouseDown(param1:Event) : void
      {
         Core.stg.removeEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         var _loc2_:CmdData = new CmdData();
         var _loc3_:XML = this.dialogXml.option[0] as XML;
         _loc2_.cmdType = _loc3_.@type;
         _loc2_.moduleName = ModuleName.module_StoryWin;
         _loc2_.data = _loc3_.@data;
         if(_loc2_.cmdType == BtnCmdType.m_nNext)
         {
            _loc2_.data = this.dialogXml.parent().@id + TaskMediator.split_next + _loc2_.data;
         }
         AppFacade.instance.sendNotification(NoticeConst.TASK_CLICKCMD,_loc2_);
      }
      
      override public function dispose() : void
      {
         Core.stg.removeEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         AppFacade.instance.removeMediator(StoryWindowMediator.NAME);
         this.rightbgBmp.bitmapData = null;
         this.leftbgBmp.bitmapData = null;
         super.dispose();
      }
   }
}

