package copy.view.mc
{
   import copy.mediator.MonsterInfoWinMediator;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.openSwitch.*;
   import game.drag.DragSourceTypeLib;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.formation.commands.CommandsType;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PersonSlot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class MySubstitutionIcon extends UISprite
   {
      
      public static var selectedFormationID:int;
      
      public var perSonHero:PersonSlot;
      
      private var lockMC:UISprite = null;
      
      public function MySubstitutionIcon()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(80,92);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("formation.43"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.y = 2;
         _loc2_.x = 2;
         _loc2_.width = 80;
         _loc2_.height = 18;
         addChild(_loc2_);
         this.perSonHero = new PersonSlot(DragSourceTypeLib.FORMATION_BENCH);
         this.perSonHero.x = 15;
         this.perSonHero.y = 30;
         this.perSonHero.enable = true;
         this.perSonHero.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
         this.perSonHero.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
         this.perSonHero.addEventListener("addHeroFormat",this.addHeroFormat_Handler);
         this.perSonHero.addEventListener("addHero",this.addHeroFormat_Handler1);
         this.addChild(this.perSonHero);
      }
      
      private function startDragHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      public function showWin() : void
      {
         var obj:Object = null;
         var str:String = null;
         var skin:UISkin = null;
         var taskid:int = 0;
         var namedes:String = null;
         var level:int = 0;
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step58))
         {
            if(this.lockMC)
            {
               this.lockMC.unSetToolTip();
               this.lockMC.dispose();
               this.removeChild(this.lockMC);
               this.lockMC = null;
               this.perSonHero.mouseEnabled = true;
               this.perSonHero.mouseChildren = true;
            }
            this.clearIconInFo();
            obj = MainData.getInstance().ownFormationsData.benchId;
            for(str in obj)
            {
               if(int(str) == selectedFormationID)
               {
                  this.updateIcon(obj[str]);
                  break;
               }
            }
         }
         else if(this.lockMC == null)
         {
            this.lockMC = new UISprite();
            skin = UIManager.getUISkin("lock");
            this.lockMC.addChild(skin);
            taskid = int(XmlManager.opentermConf.elements().(@type == OpenSwitchEnum.step58)[0].@taskid);
            namedes = XmlManager.getXml("task").elements().(@taskId == taskid)[0].@taskName;
            level = int(XmlManager.getXml("task").elements().(@taskId == taskid)[0].@rLevel);
            this.lockMC.setToolTip(StringUtil.substitute(Globalization.getString("formation.45"),level,namedes));
            addChild(this.lockMC);
            this.lockMC.x = 30;
            this.lockMC.y = 40;
            this.addChild(this.lockMC);
            this.perSonHero.mouseEnabled = false;
            this.perSonHero.mouseChildren = false;
         }
      }
      
      private function addHeroFormat_Handler(param1:DataEvent) : void
      {
         var _loc2_:Boolean = MonsterInfoWinMediator.isNPC;
         if(_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.47"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc3_:Array = MainData.getInstance().ownFormationsData.getFormationDataByID(selectedFormationID).heroList;
         var _loc4_:int = _loc3_.indexOf(int(param1.data));
         var _loc5_:int = int(MainData.getInstance().groupData.roleModle.hid);
         if(_loc4_ != -1)
         {
            if(_loc5_ == _loc3_[_loc4_])
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("formation.44"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("formation.42"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px_s
               });
            }
            return;
         }
         this.updateIcon(int(param1.data));
         AppFacade.instance.sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
            "fid":selectedFormationID,
            "formations":MainData.getInstance().ownFormationsData.getFormationDataByID(selectedFormationID).heroList,
            "benchId":int(param1.data)
         },CommandsType.COPY_FORMATION);
         param1.stopImmediatePropagation();
      }
      
      private function addHeroFormat_Handler1(param1:DataEvent) : void
      {
         var _loc2_:Boolean = MonsterInfoWinMediator.isNPC;
         if(_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.47"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc3_:Array = MainData.getInstance().ownFormationsData.getFormationDataByID(selectedFormationID).heroList;
         var _loc4_:int = _loc3_.indexOf(int(param1.data));
         var _loc5_:int = int(MainData.getInstance().groupData.roleModle.hid);
         if(_loc4_ != -1)
         {
            if(_loc5_ == _loc3_[_loc4_])
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("formation.44"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            _loc3_[_loc4_] = 0;
         }
         this.updateIcon(int(param1.data));
         AppFacade.instance.sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
            "fid":selectedFormationID,
            "formations":MainData.getInstance().ownFormationsData.getFormationDataByID(selectedFormationID).heroList,
            "benchId":int(param1.data)
         },CommandsType.COPY_FORMATION);
         param1.stopImmediatePropagation();
      }
      
      public function delHeroFormat_Handler(param1:DataEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:int = int(param1.data);
         var _loc3_:Object = MainData.getInstance().ownFormationsData.benchId;
         for(_loc4_ in _loc3_)
         {
            if(selectedFormationID == int(_loc4_) && _loc3_[_loc4_] == _loc2_)
            {
               this.clearIconInFo(_loc2_);
               _loc3_[_loc4_] = 0;
               break;
            }
         }
      }
      
      public function selectedFormationUpdate(param1:String) : void
      {
         var _loc3_:String = null;
         selectedFormationID = int(param1);
         this.clearIconInFo(int(param1));
         var _loc2_:Object = MainData.getInstance().ownFormationsData.benchId;
         for(_loc3_ in _loc2_)
         {
            if(int(_loc3_) == selectedFormationID)
            {
               this.updateIcon(_loc2_[_loc3_]);
               break;
            }
         }
      }
      
      private function updateIcon(param1:int) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         var _loc2_:HeroData = null;
         var _loc3_:Array = MainData.getInstance().groupData.list;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].hid == param1)
            {
               _loc2_ = _loc3_[_loc4_];
               break;
            }
            _loc4_++;
         }
         this.perSonHero.setItem(_loc2_,true,true,true);
      }
      
      public function clearIconInFo(param1:int = 0) : void
      {
         var _loc2_:Object = this.perSonHero.getData();
         if(_loc2_ != null)
         {
            this.perSonHero.clearInfo();
         }
      }
   }
}

