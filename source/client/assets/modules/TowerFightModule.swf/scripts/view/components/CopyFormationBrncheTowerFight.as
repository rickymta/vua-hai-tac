package view.components
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.openSwitch.*;
   import game.drag.DragSourceTypeLib;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.helpWindow.FormationHelpWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PersonSlot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CopyFormationBrncheTowerFight extends UISprite
   {
      
      private var pane_bg:UISkin;
      
      private var benchTitle:Label;
      
      public var personHero:PersonSlot;
      
      public var fid:int;
      
      public var help_Btn:Button;
      
      public function CopyFormationBrncheTowerFight()
      {
         super();
         this.pane_bg = UIManager.getUISkin("pane_bg");
         this.pane_bg.setSize(80,92);
         addChild(this.pane_bg);
         this.benchTitle = new Label(Globalization.getString("formation.43"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.benchTitle.autoSize = TextFieldAutoSize.CENTER;
         this.benchTitle.y = 2;
         this.benchTitle.x = 2;
         this.benchTitle.width = 80;
         this.benchTitle.height = 18;
         addChild(this.benchTitle);
         this.personHero = new PersonSlot(DragSourceTypeLib.FORMATION_BENCH);
         this.personHero.x = 15;
         this.personHero.y = 30;
         this.personHero.enable = true;
         addChild(this.personHero);
         this.addSp();
         this.help_Btn = new Button(Globalization.getString("Globalization.60"),TextFormatLib.format_0xFFB932_12px_songti,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.help_Btn.setTextOffset(0,-2);
         this.help_Btn.x = 10;
         this.help_Btn.y = 100;
         addChild(this.help_Btn);
         var _loc1_:int = int(MainData.getInstance().userData.cur_formation);
         var _loc2_:int = int(MainData.getInstance().ownFormationsData.benchId[_loc1_]);
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(_loc2_);
         this.personHero.setItem(_loc3_,true,true,true);
         this.help_Btn.addEventListener(MouseEvent.CLICK,this.helpHandler);
         this.personHero.addEventListener("addHero",this.addHero_Handler);
         this.personHero.addEventListener("addHeroFormat",this.addHeroFormatHandler);
         this.personHero.addEventListener("addNPCHero",this.NpcHandeler);
      }
      
      private function helpHandler(param1:MouseEvent) : void
      {
         var _loc2_:FormationHelpWindow = new FormationHelpWindow();
         PopUpCenter.addPopUp(FormationHelpWindow.NAME,_loc2_,true,true);
      }
      
      public function addSp() : void
      {
         var sp:UISprite = null;
         var xml:XML = null;
         var xmlTask:XML = null;
         var lock:UISkin = null;
         sp = new UISprite();
         addChild(sp);
         xml = XmlManager.opentermConf.elements().(@type == OpenSwitchEnum.step58)[0];
         xmlTask = XmlManager.taskConf[int(xml.@taskid)];
         lock = UIManager.getUISkin("lock");
         lock.x = 30;
         lock.y = 40;
         lock.visible = false;
         sp.addChild(lock);
         sp.setToolTip(StringUtil.substitute(Globalization.getString("formation.45"),xmlTask.@rLevel,xmlTask.@taskName));
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step58))
         {
            this.personHero.enable = true;
            sp.visible = false;
         }
         else
         {
            sp.visible = true;
            this.personHero.enable = false;
         }
      }
      
      private function NpcHandeler(param1:DataEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("houseDecoration.16"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function addHeroFormatHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         if(this.fid == 0)
         {
            this.fid = MainData.getInstance().userData.cur_formation;
         }
         var _loc2_:Array = MainData.getInstance().ownFormationsData.getFormationDataByID(this.fid).heroList.slice();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(String(_loc2_[_loc3_]) == param1.data.toString())
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("formation.42"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            _loc3_++;
         }
         this.updateBench(int(param1.data));
      }
      
      public function updateBench(param1:int) : void
      {
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.hid);
         if(_loc2_ == param1 && param1 != 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.44"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         dispatchEvent(new DataEvent("benchHeroFormation",false,false,param1.toString()));
      }
      
      private function addHero_Handler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:Vector.<uint> = MainData.getInstance().groupData.idList;
         if(_loc2_.indexOf(int(param1.data)) == -1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("houseDecoration.16"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         this.updateBench(int(param1.data));
      }
      
      public function heroIntoBattle(param1:int) : void
      {
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(param1);
         this.personHero.setItem(_loc2_,true,true,true);
      }
      
      public function delHeroBench() : void
      {
         this.personHero.setItem(null,true,true,true);
         this.personHero.clearInfo();
      }
   }
}

