package game.modules.dayTask.view.com
{
   import flash.display.MovieClip;
   import game.data.MainData;
   import game.data.task.DayTaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.Slot;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.AutoLoadMovieClip;
   
   public class QualityTaskIcon extends ItemRender
   {
      
      private var bgicon:UISkin;
      
      private var icon:AutoLoadBmp;
      
      private var qualityicon:UISkin;
      
      public var taskid:int;
      
      public var taskinfo:DayTaskInfo;
      
      public var pos:int;
      
      private var exeBg:UISkin;
      
      private var mc:AutoLoadMovieClip = new AutoLoadMovieClip();
      
      public var lightEffectMC:MovieClip;
      
      public function QualityTaskIcon()
      {
         super();
         this.bgicon = UIManager.getUISkin("slot_bg");
         addChild(this.bgicon);
         this.icon = new AutoLoadBmp();
         addChild(this.icon);
         this.exeBg = UIManager.getUISkin("bj_2");
         addChild(this.exeBg);
         this.exeBg.visible = false;
         this.exeBg.x = this.bgicon.width - this.exeBg.width;
         this.exeBg.y = this.bgicon.height - this.exeBg.height;
         this.buttonMode = true;
         addChild(this.mc);
         this.mc.mouseChildren = false;
         this.mc.mouseEnabled = false;
         this.mc.setData("MC_BAOSHITANSUO_50","swfs/mc/MC_BAOSHITANSUO.swf");
         this.mc.visible = false;
         this.mc.x = 48 / 2;
         this.mc.y = 48 / 2;
         this.lightEffectMC = AssetManager.getMc("RightLight50");
         this.lightEffectMC.x = 25;
         this.lightEffectMC.y = 25;
         this.lightEffectMC.visible = false;
         this.lightEffectMC.stop();
         addChild(this.lightEffectMC);
         addChild(this.selectPane);
         addChild(this.focusPane);
      }
      
      public function updateState(param1:int) : void
      {
         switch(param1)
         {
            case TaskState.t_Finish:
            case TaskState.t_Execute:
               this.exeBg.visible = true;
               break;
            default:
               this.exeBg.visible = false;
         }
      }
      
      public function show(param1:int, param2:int) : void
      {
         this.taskid = param1;
         this.pos = param2;
         this.mc.visible = false;
         this.mc.stop();
         if(this.qualityicon)
         {
            this.qualityicon.parent.removeChild(this.qualityicon);
         }
         if(param1 == -1)
         {
            this.updateState(99999);
            this.icon.visible = false;
            this.qualityicon = null;
            this.unSetToolTip();
         }
         else
         {
            this.icon.setUrl(UrlManager.getDayTaskIcon(XmlManager.dayTaskConf[param1].@type.toString()));
            this.qualityicon = Slot.getQualityBorder(XmlManager.dayTaskConf[param1].@quality);
            this.icon.visible = true;
            this.setToolTip(XmlManager.dayTaskConf[param1].@taskname);
            if(MainData.getInstance().dayTaskData.getTaskForKey(param1,param2).taskState == TaskState.t_Finish)
            {
               this.mc.visible = true;
               this.mc.play(1,true);
            }
         }
         if(this.qualityicon)
         {
            addChildAt(this.qualityicon,1);
         }
      }
   }
}

